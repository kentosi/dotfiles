local opt = vim.opt

opt.wrap = true
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.cmdheight = 1
opt.swapfile = false
opt.backup = false
opt.undofile = true
opt.updatetime = 1000
opt.number = true
opt.relativenumber = true
opt.incsearch = true
opt.hidden = true
opt.ignorecase = true
opt.smartcase = true
opt.splitbelow = true
opt.splitright = true
opt.laststatus = 2
opt.colorcolumn = "100"
opt.termguicolors = true
opt.showmode = false

-- Over SSH, route the + and * registers through OSC 52 so yanks reach the
-- local machine's clipboard (needs a terminal with OSC 52 support).
if vim.fn.has("nvim-0.10") == 1 and vim.env.SSH_TTY then
  local osc52 = require("vim.ui.clipboard.osc52")
  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
    paste = { ["+"] = osc52.paste("+"), ["*"] = osc52.paste("*") },
  }
end
