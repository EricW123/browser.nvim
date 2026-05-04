local plenary_dir = os.getenv("PLENARY_DIR")
  or vim.fn.expand("~/.local/share/nvim/lazy/plenary.nvim")

if vim.fn.isdirectory(plenary_dir) == 0 then
  plenary_dir = "/tmp/plenary.nvim"
  if vim.fn.isdirectory(plenary_dir) == 0 then
    vim.fn.system({ "git", "clone", "https://github.com/nvim-lua/plenary.nvim", plenary_dir })
  end
end

vim.opt.rtp:append(".")
vim.opt.rtp:append(plenary_dir)

vim.cmd("runtime plugin/plenary.vim")
require("plenary.busted")
