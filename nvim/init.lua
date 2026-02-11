-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- Set options
local set = vim.opt

-- Set tab settings
local TAB_WIDTH = 2
set.tabstop = TAB_WIDTH
set.softtabstop = TAB_WIDTH
set.shiftwidth = TAB_WIDTH
set.smarttab = true
set.expandtab = true
