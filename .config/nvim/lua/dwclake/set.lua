vim.opt.guicursor =
	"n-v-c-sm:block-blinkwait300-blinkon700-blinkoff300,i-ci-ve:ver30-blinkwait300-blinkon700-blinkoff300,r-cr-o:hor25-blinkwait300-blinkon700-blinkoff300"

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = false
vim.opt.smartindent = true

vim.opt.textwidth = 0
vim.opt.wrapmargin = 0
vim.opt.wrap = true
vim.opt.breakindent = true
vim.opt.showbreak = "|—/ "
vim.opt.breakindentopt = "shift:4,min:20"
vim.opt.linebreak = true

vim.opt.colorcolumn = "80"
vim.opt.winborder = "rounded"
vim.opt.foldenable = false

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50

-- Zig's runtime files: no format or autofix on save.
vim.g.zig_fmt_autosave = 0
vim.g.zig_enable_autofix = 0

vim.diagnostic.config({
	virtual_lines = true,
	signs = true,
	update_in_insert = true,
})
