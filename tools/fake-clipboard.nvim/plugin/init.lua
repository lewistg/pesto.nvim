---@alias fake_clipboard.RegisterData [string[], string]

---@type fake_clipboard.RegisterData
local quote_plus = { {}, '' }

---@type fake_clipboard.RegisterData
local quote_star = { {}, '' }

--- See: `:help clipboard`
vim.g.clipboard = {
  ['name'] = 'fake-clipboard',
  ['copy'] = {
    ['+'] = function(lines, regtype)
      quote_plus = { lines, regtype }
    end,
    ['*'] = function(lines, regtype)
      quote_star = { lines, regtype }
    end,
  },
  ['paste'] = {
    ['+'] = function()
      return quote_plus
    end,
    ['*'] = function()
      return quote_star
    end,
  },
}
