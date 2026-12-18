return {
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
      "folke/snacks.nvim",
    },
    cmd = "Neogit",
    keys = {
      { "<leader>gg", "<cmd>Neogit<cr>", desc = "Neogit (Source Control)" },
      { "<leader>gc", "<cmd>Neogit commit<cr>", desc = "Git Commit (Neogit)" },
    },
    opts = {
      treesitter_diff_highlight = true,
      kind = "auto",
      commit_editor = {
        kind = "split",
        staged_diff_split_kind = "vsplit",
      },
      signs = {
        item = { "", "" },
        section = { "", "" },
      },
      integrations = {
        diffview = true,
        snacks = true,
      },
      mappings = {
        commit_editor = {
          ["<M-CR>"] = "Submit",
        },
        commit_editor_I = {
          ["<M-CR>"] = "Submit",
        },
      },
    },
  },
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    keys = {
      { "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Diffview Open" },
      { "<leader>gx", "<cmd>DiffviewClose<cr>", desc = "Diffview Close" },
      { "<leader>gH", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview File History" },
    },
    opts = {
      enhanced_diff_hl = true,
      keymaps = {
        view = {
          { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close Diffview" } },
        },
        file_panel = {
          { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close Diffview" } },
          { "n", "cc", "<cmd>Neogit commit<cr>", { desc = "Commit (Neogit)" } },
        },
        file_history_panel = {
          { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close Diffview" } },
        },
      },
    },
  },
}
