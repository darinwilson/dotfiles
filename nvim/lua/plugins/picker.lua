return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        layouts = {
          stacked = {
            layout = {
              backdrop = false,
              width = 0.95,
              height = 0.95,
              box = "vertical",
              border = true,
              title = "{title} {live} {flags}",
              title_pos = "center",
              { win = "input", height = 1, border = "bottom" },
              { win = "list", border = "none" },
              { win = "preview", title = "{preview}", height = 0.6, border = "top" },
            },
          },
        },
        layout = { preset = "stacked" },
      },
    },
  },
}
