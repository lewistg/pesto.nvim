local M = {}

local TEST_TMPDIR = os.getenv('TEST_TMPDIR')

function M.set_up_repo_fixture(repo_runfile_path)
  local rlocation = require('rules_nvim.rlocation')
  local bazel_repo_dir = rlocation.rlocation(repo_runfile_path)

  rlocation.copy_runfile_dir(bazel_repo_dir, TEST_TMPDIR)

  return vim.fs.joinpath(TEST_TMPDIR, vim.fs.basename(bazel_repo_dir))
end

return M
