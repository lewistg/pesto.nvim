local rlocation = require('rlocation')
local data = rlocation.rlocation("_main/tools/rules_nvim_lua/tests/basic_nvim_lua_binary/data.txt")
local lines = vim.fn.readfile(data)

io.write(lines[1])
