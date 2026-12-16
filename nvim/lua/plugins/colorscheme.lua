return {
  { "projekt0n/github-nvim-theme", lazy = false, priority = 1000 },
  {
    "f-person/auto-dark-mode.nvim",
    opts = {
      update_interval = 1000,
      set_dark_mode = function()
        vim.cmd("colorscheme github_dark")
      end,
      set_light_mode = function()
        vim.cmd("colorscheme github_light")
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "github_dark" },
  },
}
