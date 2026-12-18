-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

local function augroup(name)
  return vim.api.nvim_create_augroup("vscode_" .. name, { clear = true })
end

-- Auto-save modified file buffers on focus loss or buffer leave
vim.api.nvim_create_autocmd({ "FocusLost", "BufLeave" }, {
  group = augroup("auto_save"),
  callback = function(ev)
    local buf = ev.buf
    if
      vim.api.nvim_buf_is_valid(buf)
      and vim.bo[buf].modified
      and vim.bo[buf].buftype == ""
      and vim.bo[buf].modifiable
      and vim.api.nvim_buf_get_name(buf) ~= ""
    then
      vim.api.nvim_buf_call(buf, function()
        vim.cmd("silent! update")
      end)
    end
  end,
})

-- Refresh volt context-menu highlights after theme switches
vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup("volt_highlights"),
  callback = function()
    package.loaded["volt.highlights"] = nil
  end,
})

-- Ensure nvzone/menu global <LeftMouse> auto-close mapping is cleaned up on menu close
vim.api.nvim_create_autocmd("FileType", {
  group = augroup("menu_cleanup"),
  pattern = "NvMenu",
  callback = function(ev)
    vim.api.nvim_create_autocmd("BufWipeout", {
      buffer = ev.buf,
      once = true,
      callback = function()
        vim.schedule(function()
          local ok, state = pcall(require, "menu.state")
          if ok and #state.bufids == 0 then
            pcall(vim.keymap.del, "n", "<LeftMouse>")
          end
        end)
      end,
    })
  end,
})

-- Auto-restore saved workspace session when launched without arguments
vim.api.nvim_create_autocmd("User", {
  group = augroup("restore_session"),
  pattern = "SnacksDashboardOpened",
  once = true,
  callback = function()
    if vim.fn.argc(-1) ~= 0 then
      return
    end
    local persistence = require("persistence")
    local has_session = vim.fn.filereadable(persistence.current()) == 1
      or vim.fn.filereadable(persistence.current({ branch = false })) == 1
    if has_session then
      vim.schedule(function()
        persistence.load()
      end)
    end
  end,
})
