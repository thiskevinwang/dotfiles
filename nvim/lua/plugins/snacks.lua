local git_picker_win = {
  input = {
    keys = {
      ["<a-g>"] = { "git_commit", mode = { "n", "i" } },
    },
  },
  list = {
    keys = {
      ["s"] = "git_stage",
      ["X"] = "git_restore",
      ["<a-g>"] = "git_commit",
    },
  },
}

return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      actions = {
        git_commit = function(picker)
          picker:close()
          vim.schedule(function()
            require("neogit").open({ "commit" })
          end)
        end,
      },
      sources = {
        explorer = {
          hidden = true,
          ignored = false,
          diagnostics_open = true,
          git_status_open = true,
          include = {
            "**/.env",
            "**/.env.*",
          },
        },
        git_status = { win = vim.deepcopy(git_picker_win) },
        git_diff = { win = vim.deepcopy(git_picker_win) },
      },
    },
  },
}
