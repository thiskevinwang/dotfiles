local M = {}

local function sched(fn)
  return function()
    vim.schedule(fn)
  end
end

local function explorer_action(name)
  return sched(function()
    local picker = Snacks.picker.get({ source = "explorer" })[1]
    if picker then
      picker:action(name)
    end
  end)
end

function M.visual_menu(buf)
  local start_line = vim.fn.line("'<")
  local end_line = vim.fn.line("'>")
  local items = {
    {
      name = "󰆏  Copy",
      cmd = sched(function()
        vim.cmd('normal! gv"+y')
      end),
      rtxt = "y",
    },
    {
      name = "󰆐  Cut",
      cmd = sched(function()
        vim.cmd('normal! gv"+x')
      end),
      rtxt = "x",
    },
    { name = "separator" },
  }

  if #vim.lsp.get_clients({ bufnr = buf }) > 0 then
    items[#items + 1] = {
      name = "󰁨  Code Action (Selection)",
      cmd = sched(function()
        vim.cmd("normal! gv")
        vim.lsp.buf.code_action()
      end),
      rtxt = "<leader>ca",
    }
  end

  items[#items + 1] = {
    name = "󰉼  Format Selection",
    cmd = sched(function()
      vim.cmd("normal! gv")
      LazyVim.format({ force = true })
    end),
    rtxt = "<leader>cf",
  }
  items[#items + 1] = {
    name = "󰊢  Stage Selected Lines",
    cmd = sched(function()
      require("gitsigns").stage_hunk({ start_line, end_line })
    end),
    rtxt = "<leader>ghs",
  }
  items[#items + 1] = { name = "separator" }

  if vim.fn.exists(":CodexSend") == 2 then
    items[#items + 1] = {
      name = "󰚩  Send Selection to Codex",
      cmd = sched(function()
        vim.cmd(("%d,%dCodexSend"):format(start_line, end_line))
      end),
      rtxt = "<leader>as",
    }
  end

  items[#items + 1] = {
    name = "󰍉  Search Selection",
    cmd = sched(function()
      vim.cmd("normal! gv")
      Snacks.picker.grep_word()
    end),
    rtxt = "<leader>sw",
  }
  items[#items + 1] = {
    name = "󰇀  Multicursor All Matches",
    cmd = sched(function()
      vim.cmd("normal! gv")
      require("multicursor-nvim").matchAllAddCursors()
    end),
    rtxt = "<leader>mA",
  }

  return items
end

function M.explorer_menu()
  return {
    { name = "󰏌  Open", cmd = explorer_action("confirm"), rtxt = "<CR>" },
    { name = "󰎔  New File / Folder", cmd = explorer_action("explorer_add"), rtxt = "a" },
    { name = "󰑕  Rename", cmd = explorer_action("explorer_rename"), rtxt = "r" },
    { name = "󰆴  Delete", hl = "ExRed", cmd = explorer_action("explorer_del"), rtxt = "d" },
    { name = "separator" },
    { name = "󰆏  Copy", cmd = explorer_action("explorer_copy"), rtxt = "c" },
    { name = "󰆒  Paste", cmd = explorer_action("explorer_paste"), rtxt = "p" },
    { name = "󰅍  Copy Path", cmd = explorer_action("explorer_yank"), rtxt = "y" },
    { name = "  Open in System", cmd = explorer_action("explorer_open"), rtxt = "o" },
    { name = "separator" },
    { name = "󰈉  Find in Folder", cmd = explorer_action("picker_grep"), rtxt = "<leader>/" },
    { name = "󰘓  Toggle Hidden", cmd = explorer_action("toggle_hidden"), rtxt = "H" },
    { name = "󰊢  Toggle Ignored", cmd = explorer_action("toggle_ignored"), rtxt = "I" },
  }
end

function M.terminal_menu(buf, win)
  return {
    {
      name = "󰆒  Paste",
      cmd = sched(function()
        local chan = vim.bo[buf].channel
        if chan and chan > 0 then
          vim.api.nvim_chan_send(chan, vim.fn.getreg("+"))
        end
      end),
    },
    {
      name = "  New Terminal",
      cmd = sched(function()
        Snacks.terminal(nil, { cwd = LazyVim.root() })
      end),
      rtxt = "<leader>ft",
    },
    {
      name = "󰅖  Hide Terminal",
      cmd = sched(function()
        if vim.api.nvim_win_is_valid(win) then
          vim.api.nvim_win_hide(win)
        end
      end),
      rtxt = "<C-/>",
    },
  }
end

function M.editor_menu(buf)
  local items = {}
  local url = require("vim.ui")._get_urls()[1]
  if url and vim.startswith(url, "http") then
    items[#items + 1] = {
      name = "  Open URL in Browser",
      cmd = sched(function()
        vim.ui.open(url)
      end),
      rtxt = "gx",
    }
    items[#items + 1] = { name = "separator" }
  end

  if #vim.lsp.get_clients({ bufnr = buf }) > 0 then
    vim.list_extend(items, {
      { name = "󰅩  Go to Definition", cmd = sched(vim.lsp.buf.definition), rtxt = "gd" },
      {
        name = "󰈇  Go to References",
        cmd = sched(function()
          Snacks.picker.lsp_references()
        end),
        rtxt = "gr",
      },
      { name = "󰡱  Go to Implementation", cmd = sched(vim.lsp.buf.implementation), rtxt = "gI" },
      { name = "󰋗  Hover Docs", cmd = sched(vim.lsp.buf.hover), rtxt = "K" },
      { name = "separator" },
      { name = "󰁨  Code Action...", cmd = sched(vim.lsp.buf.code_action), rtxt = "<leader>ca" },
      {
        name = "󰑕  Rename Symbol",
        cmd = sched(function()
          vim.api.nvim_feedkeys(":IncRename " .. vim.fn.expand("<cword>"), "n", false)
        end),
        rtxt = "<leader>cr",
      },
      {
        name = "󰉼  Format Document",
        cmd = sched(function()
          LazyVim.format({ force = true })
        end),
        rtxt = "<leader>cf",
      },
    })
  end

  if next(vim.diagnostic.get(buf)) ~= nil then
    vim.list_extend(items, {
      { name = "  Line Diagnostics", cmd = sched(vim.diagnostic.open_float), rtxt = "<leader>cd" },
      {
        name = "󰒡  All Diagnostics",
        cmd = sched(function()
          vim.cmd("Trouble diagnostics toggle")
        end),
        rtxt = "<leader>xx",
      },
    })
  end

  if #items > 0 and items[#items].name ~= "separator" then
    items[#items + 1] = { name = "separator" }
  end

  items[#items + 1] = {
    name = "󰊢  Git",
    hl = "ExBlue",
    items = {
      {
        name = "󰍉  Preview Hunk",
        cmd = sched(function()
          require("gitsigns").preview_hunk_inline()
        end),
        rtxt = "<leader>ghp",
      },
      {
        name = "󰐕  Stage Hunk",
        cmd = sched(function()
          require("gitsigns").stage_hunk()
        end),
        rtxt = "<leader>ghs",
      },
      {
        name = "󰜉  Reset Hunk",
        cmd = sched(function()
          require("gitsigns").reset_hunk()
        end),
        rtxt = "<leader>ghr",
      },
      {
        name = "󰊢  Blame Line",
        cmd = sched(function()
          require("gitsigns").blame_line({ full = true })
        end),
        rtxt = "<leader>ghb",
      },
      { name = "separator" },
      {
        name = "󰦨  Diffview",
        cmd = sched(function()
          vim.cmd("DiffviewOpen")
        end),
        rtxt = "<leader>gv",
      },
      { name = "󰊢  Neogit", cmd = sched(function()
        vim.cmd("Neogit")
      end), rtxt = "<leader>gg" },
    },
  }

  if vim.fn.exists(":CodexAdd") == 2 then
    items[#items + 1] = {
      name = "󰚩  Codex",
      hl = "ExGreen",
      items = {
        {
          name = "󰐕  Add File to Codex",
          cmd = sched(function()
            vim.cmd("CodexAdd")
          end),
          rtxt = "<leader>ab",
        },
        {
          name = "󰚩  Toggle Codex",
          cmd = sched(function()
            vim.cmd("Codex")
          end),
          rtxt = "<leader>ac",
        },
        {
          name = "󰦨  Codex Diff",
          cmd = sched(function()
            vim.cmd("CodexDiff")
          end),
          rtxt = "<leader>ad",
        },
      },
    }
  end

  vim.list_extend(items, {
    { name = "separator" },
    {
      name = "󰆒  Paste",
      cmd = sched(function()
        vim.cmd('normal! "+gP')
      end),
    },
    {
      name = "󰒆  Select All",
      cmd = sched(function()
        vim.cmd("normal! ggVG")
      end),
    },
    {
      name = "󰈉  Find in Project",
      cmd = sched(function()
        Snacks.picker.grep()
      end),
      rtxt = "<leader>/",
    },
  })

  return items
end

function M.tab_menu(bufnr)
  return {
    {
      name = "󰏌  Focus Tab",
      cmd = sched(function()
        if vim.api.nvim_buf_is_valid(bufnr) then
          vim.api.nvim_set_current_buf(bufnr)
        end
      end),
    },
    {
      name = "󰐃  Toggle Pin",
      cmd = sched(function()
        if vim.api.nvim_buf_is_valid(bufnr) then
          vim.api.nvim_set_current_buf(bufnr)
          vim.cmd("BufferLineTogglePin")
        end
      end),
      rtxt = "<leader>bp",
    },
    {
      name = "󰅍  Copy Relative Path",
      cmd = sched(function()
        local path = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(bufnr), ":.")
        vim.fn.setreg("+", path)
      end),
    },
    { name = "separator" },
    {
      name = "󰅖  Close Tab",
      cmd = sched(function()
        Snacks.bufdelete(bufnr)
      end),
    },
    {
      name = "󰅗  Close Other Tabs",
      cmd = sched(function()
        if vim.api.nvim_buf_is_valid(bufnr) then
          vim.api.nvim_set_current_buf(bufnr)
          Snacks.bufdelete.other()
        end
      end),
      rtxt = "<leader>bo",
    },
    {
      name = "󰁌  Close Tabs to Right",
      cmd = sched(function()
        if vim.api.nvim_buf_is_valid(bufnr) then
          vim.api.nvim_set_current_buf(bufnr)
          vim.cmd("BufferLineCloseRight")
        end
      end),
      rtxt = "<leader>br",
    },
  }
end

function M.open_at_mouse()
  require("menu.utils").delete_old_menus()

  local mode = vim.fn.mode(true)
  local is_visual = mode:find("[vV\22]") ~= nil
  if is_visual then
    vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "nx", false)
    local buf = vim.api.nvim_get_current_buf()
    require("menu").open(M.visual_menu(buf), { mouse = true, border = true })
    return
  end

  vim.cmd.exec('"normal! \\<RightMouse>"')
  local mouse = vim.fn.getmousepos()
  local win = mouse.winid > 0 and mouse.winid or vim.api.nvim_get_current_win()
  local buf = vim.api.nvim_win_get_buf(win)
  local ft = vim.bo[buf].filetype

  local items
  if ft == "snacks_picker_list" then
    items = M.explorer_menu()
  elseif vim.bo[buf].buftype == "terminal" then
    items = M.terminal_menu(buf, win)
  else
    items = M.editor_menu(buf)
  end

  require("menu").open(items, { mouse = true, border = true })
end

function M.open_for_tab(bufnr)
  require("menu.utils").delete_old_menus()
  require("menu").open(M.tab_menu(bufnr), { mouse = true, border = true })
end

return M
