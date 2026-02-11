local function get_spelling()
  return string.upper(vim.bo.spelllang)
end

local function show_spelling()
  return vim.bo.filetype == "markdown" and vim.wo.spell
end

return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  opts = function(_, opts)
    table.insert(opts.sections.lualine_x, {
      get_spelling,
      cond = show_spelling,
      color = { fg = Snacks.util.color("Constant") },
    })
  end,
}
