local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"

-- Tab settings
opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true
opt.autoindent = true

opt.wrap = false

-- Undo file
vim.fn.mkdir(vim.fn.stdpath("state") .. "/undo", "p")
opt.undodir = vim.fn.stdpath("state") .. "/undo"
opt.undofile = true

opt.ignorecase = true
opt.smartcase = true

opt.termguicolors = true
opt.background = "dark"

-- Minimal number of screen lines to keep above and below the cursor.
opt.scrolloff = 10

opt.updatetime = 1000
opt.tildeop = true

-- folds
opt.foldlevelstart = 99
opt.foldminlines = 8

-- spelling
opt.spell = true
opt.spelllang = { "en" }

opt.autowrite = true

-- cursorline
opt.cursorline = true
opt.cursorcolumn = true

opt.sessionoptions = "buffers,curdir,folds,globals,tabpages,winpos,winsize"
vim.keymap.set({ "n", "i" }, "<C-s>", "<cmd>w<cr>", { desc = "Save buffer" })
vim.keymap.set({ "n", "i" }, "<A-S-s>", "<cmd>wa<cr>", { desc = "Save all buffer" })
vim.keymap.set({ "n", "i" }, "<A-S-q>", "<cmd>wqa<cr>", { desc = "Save all and quit" })
