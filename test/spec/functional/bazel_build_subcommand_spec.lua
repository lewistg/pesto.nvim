describe('open BUILD file subcommands', function()
  ---@type integer
  local nvim_chan

  ---@type string
  local nvim_bin

  ---@type string
  local bazel_bin

  ---@type table
  local job_opts

  ---@type pesto.FunctionalTestHelper
  local functional_test_helper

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

  ---@param bazel_args string[]
  local function test_bazel_command(bazel_args)
    vim.rpcrequest(
      nvim_chan,
      'nvim_cmd',
      { cmd = 'edit', args = { 'foo/foo1/foo2/foo3/foo3.sh' } },
      {}
    )

    local subcommand = vim.iter({ 'bazel', bazel_args }):flatten():totable()
    vim.rpcrequest(nvim_chan, 'nvim_cmd', { cmd = 'Pesto', args = subcommand }, {})

    -- There should be two windows open in the current tab
    local curr_tab_page_nr = vim.rpcrequest(nvim_chan, 'nvim_call_function', 'tabpagenr', { '$' })
    local tab_info =
      vim.rpcrequest(nvim_chan, 'nvim_call_function', 'gettabinfo', { curr_tab_page_nr })

    -- There should be two windows open now
    assert.are.same(2, #tab_info[1].windows)

    --- One of the windows should be the build window
    local build_win_ids = functional_test_helper:find_build_windows()
    assert.are.equal(1, #build_win_ids)

    local wait_status = vim.fn.wait(60 * 1000, function()
      return functional_test_helper:get_build_exit_code() == 0
    end)

    assert.are.equal(0, wait_status)
  end

  it('bazel build runs in a new terminal window', function()
    test_bazel_command({ 'build', '//foo/foo1/foo2/foo3' })
  end)

  it('bazel test runs in a new terminal window', function()
    test_bazel_command({ 'test', '//foo/foo1/foo2/foo3:foo1_spec' })
  end)

  it('bazel run runs in a new terminal window', function()
    test_bazel_command({ 'run', '//foo/foo1/foo2/foo3' })
  end)
end)
