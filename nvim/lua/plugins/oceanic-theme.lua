return {
  -- add custom colorscheme
  { "darinwilson/oceanic-next" },

  -- load colorscheme at startup
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        vim.cmd.colorscheme("OceanicNext")
        -- OceanicNext doesn't define NormalFloat, so Neovim's near-black default shows through
        vim.api.nvim_set_hl(0, "NormalFloat", { link = "Normal" })
      end,
    },
  },
}
