-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.ai_cmp = false

-- Neovim doesn't auto-detect OSC 52 support under Herdr, so force it over SSH
if vim.env.SSH_CONNECTION then
  vim.g.clipboard = "osc52"
end
