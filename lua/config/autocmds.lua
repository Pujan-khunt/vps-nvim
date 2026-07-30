-- Set Neovim Transparency to 0.
vim.api.nvim_create_autocmd("VimEnter", {
  pattern = "*",
  callback = function()
    local hl_groups = { "Normal", "NormalFloat", "FloatBorder", "Pmenu", "SignColumn" }
    for _, group in ipairs(hl_groups) do
      vim.api.nvim_set_hl(0, group, { bg = "none", ctermbg = "none" })
    end
  end,
})

