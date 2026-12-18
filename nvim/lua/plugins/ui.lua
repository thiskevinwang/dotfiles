return {
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        always_show_bufferline = true,
        middle_mouse_command = function(n)
          Snacks.bufdelete(n)
        end,
        right_mouse_command = function(n)
          require("config.context_menu").open_for_tab(n)
        end,
      },
    },
  },
  { "nvzone/volt", lazy = true },
  { "nvzone/menu", lazy = true },
}
