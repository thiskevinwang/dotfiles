local dir = vim.fn.expand("~/repos/codex-lazyvim")
if vim.fn.isdirectory(dir) == 0 then
  return {}
end

return {
  dir = dir,
  main = "codex",
  lazy = false,
  opts = { keymaps = true },
}
