describe('open BUILD file subcommands', function()
  ---@type integer
  local nvim_chan

  ---@type string
  local nvim_bin

  ---@type table
  local job_opts

  ---@type string
  local bazel_bin

  ---@type pesto.FunctionalTestHelper
  local functional_test_helper

  ---@type pesto.BuildWindowTestHelper
  local build_window_test_helper

  ---@type string
  local fixture_repo

  setup(function()
    local rlocation = require('rules_nvim.rlocation')
    nvim_bin = rlocation.get_nvim_bin()

    local functional_test_setup = require('pesto.test.functional_test_setup')

    fixture_repo =
      functional_test_setup.set_up_repo_fixture('_main/test/spec/functional/bazel_repo_fixture')

    local nvim_environment = require('rules_nvim.nvim_environment')
    local xdg_env_vars = nvim_environment.set_up_nvim_environment('nvim_env')

    job_opts = {
      rpc = true,
      cwd = fixture_repo,
      env = xdg_env_vars,
    }

    bazel_bin = rlocation.rlocation('bazel/file/downloaded')
  end)

  before_each(function()
    nvim_chan = vim.fn.jobstart({ nvim_bin, '--embed', '--headless' }, job_opts)

    functional_test_helper = require('pesto.test.functional_test_helper'):new(nvim_chan)
    build_window_test_helper =
      require('pesto.test.build_window_test_helper'):new(nvim_chan, functional_test_helper)

    functional_test_helper:set_bazel_executable(bazel_bin)
  end)

  after_each(function()
    vim.fn.jobstop(nvim_chan)
  end)

  it('compile-one-dep builds some dependency for the currently open source file', function()
    vim.rpcrequest(nvim_chan, 'nvim_cmd', { cmd = 'edit', args = { 'hello-world/main.c' } }, {})

    local subcommand = { 'compile-one-dep' }
    vim.rpcrequest(nvim_chan, 'nvim_cmd', { cmd = 'Pesto', args = subcommand }, {})

    build_window_test_helper:verify_build_window_opens()
  end)

  it(
    'compile-one-dep builds some dependency for the currently open source file even when the package is in an ancestor directory',
    function()
      local src_dir = vim.fs.joinpath(fixture_repo, 'java/src/main/java/com/example')
      vim.rpcrequest(
        nvim_chan,
        'nvim_cmd',
        { cmd = 'edit', args = { vim.fs.joinpath(src_dir, 'Main.java') } },
        {}
      )

      local build_file = vim.rpcrequest(
        nvim_chan,
        'nvim_exec_lua',
        "return require('pesto.bazel.repo').find_build_file()",
        {}
      )

      -- Make sure the build file is in a different directory (should be an ancestor)
      assert.are_not.equal(src_dir, vim.fs.dirname(build_file))

      local subcommand = { 'compile-one-dep' }
      vim.rpcrequest(nvim_chan, 'nvim_cmd', { cmd = 'Pesto', args = subcommand }, {})

      build_window_test_helper:verify_build_window_opens()
    end
  )
end)
