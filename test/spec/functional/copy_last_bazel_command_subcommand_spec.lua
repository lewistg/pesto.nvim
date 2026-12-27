describe('copy-last-bazel-command', function()
  ---@type integer
  local nvim_chan

  ---@type string
  local nvim_bin

  ---@type table
  local job_opts

  ---@type pesto.FunctionalTestHelper
  local functional_test_helper

  ---@type string
  local bazel_bin

  setup(function()
    local rlocation = require('rules_nvim.rlocation')

    nvim_bin = rlocation.get_nvim_bin()

    local functional_test_setup = require('pesto.test.functional_test_setup')
    local fixture_repo =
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

    functional_test_helper:set_bazel_executable(bazel_bin)
  end)

  after_each(function()
    vim.fn.jobstop(nvim_chan)
  end)

  it('copy-last-bazel-command yanks the last run Bazel command to "" and "+', function()
    vim.rpcrequest(nvim_chan, 'nvim_cmd', { cmd = 'edit', args = { 'hello-world/main.c' } }, {})

    local subcommand = { 'build' }
    vim.rpcrequest(nvim_chan, 'nvim_cmd', { cmd = 'Pesto', args = subcommand }, {})
    local exit_code = functional_test_helper:wait_for_build(60 * 1000)
    assert.are.same(0, exit_code)

    vim.rpcrequest(
      nvim_chan,
      'nvim_cmd',
      { cmd = 'Pesto', args = { 'copy-last-bazel-command' } },
      {}
    )

    local expected_command_pattern = '(cd [^%s]*/bazel_repo_fixture/hello%-world && '
      .. vim.pesc(bazel_bin)
      .. ' build //hello%-world:all)'

    local plus_reg = vim.rpcrequest(nvim_chan, 'nvim_call_function', 'getreg', { '+' }) or ''
    local unnnamed_reg = vim.rpcrequest(nvim_chan, 'nvim_call_function', 'getreg', { '"' }) or ''

    assert.truthy(string.match(plus_reg, expected_command_pattern))
    assert.truthy(string.match(unnnamed_reg, expected_command_pattern))
  end)
end)
