describe('test subcommand', function()
  local nvim_chan

  ---@type pesto.BuildWindowTestHelper
  local build_window_test_helper

  setup(function()
    local rlocation = require('rules_nvim.rlocation')
    local nvim_bin = rlocation.get_nvim_bin()

    local functional_test_setup = require('pesto.test.functional_test_setup')
    local fixture_repo =
      functional_test_setup.set_up_repo_fixture('_main/test/spec/functional/bazel_repo_fixture')

    local nvim_environment = require('rules_nvim.nvim_environment')
    local xdg_env_vars = nvim_environment.set_up_nvim_environment('nvim_env')

    local job_opts = {
      rpc = true,
      cwd = fixture_repo,
      env = xdg_env_vars,
    }

    nvim_chan = vim.fn.jobstart({ nvim_bin, '--embed', '--headless' }, job_opts)
    local functional_test_helper = require('pesto.test.functional_test_helper'):new(nvim_chan)
    build_window_test_helper =
      require('pesto.test.build_window_test_helper'):new(nvim_chan, functional_test_helper)

    local bazel_bin = rlocation.rlocation('bazel/file/downloaded')

    functional_test_helper:set_bazel_executable(bazel_bin)
  end)

  teardown(function()
    vim.fn.jobstop(nvim_chan)
  end)

  it('runs the tests', function()
    vim.rpcrequest(
      nvim_chan,
      'nvim_cmd',
      { cmd = 'edit', args = { 'java/src/test/java/com/example/ExampleTest.java' } },
      {}
    )

    local subcommand = { 'test' }
    vim.rpcrequest(nvim_chan, 'nvim_cmd', { cmd = 'Pesto', args = subcommand }, {})

    build_window_test_helper:verify_build_window_opens()
  end)
end)
