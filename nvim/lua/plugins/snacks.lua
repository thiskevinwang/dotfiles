return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          hidden = true,
          ignored = false,
          include = {
            "**/.env",
            "**/.env.*",
          },
        },
      },
    },
  },
}
