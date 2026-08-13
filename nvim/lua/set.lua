local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"

-- Tab settings
opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 1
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

opt.splitbelow = true
opt.splitright = true

opt.splitkeep = "screen"

vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { desc = "yank to system clipoard" })
vim.keymap.set({ "n", "v" }, "<leader>p", '"+p', { desc = "put from system clipoard" })
vim.keymap.set({ "n", "v" }, "<leader>Y", '"+Y', { desc = "YANK to system clipoard" })
vim.keymap.set({ "n", "v" }, "<leader>P", '"+P', { desc = "PUT from system clipoard" })
vim.keymap.set("t", "<C-\\>", "<C-\\><C-n>", {
	desc = "Exit terminal mode",
})

vim.keymap.set({ "i" }, "<leader>lq", require("blink.cmp").hide, { desc = "LSP quit compleating" })
vim.api.nvim_create_autocmd("FileType", {
	pattern = "help",
	callback = function()
		vim.cmd("wincmd L")
	end,
})

vim.keymap.set("n", "<leader>qq", "<cmd>bdelete<cr>", { desc = "delete / close current buffer" })
vim.keymap.set("n", "<leader>q!", "<cmd>bdelete!<cr>", { desc = "DELETE!(force) / close current buffer" })
vim.keymap.set("n", "<leader>s", function()
	vim.cmd("vsplit")
	vim.cmd("bnext")
end, { desc = "Create verical split from 2 open buffers" })

vim.keymap.set("n", "<leader>qr", function()
	vim.cmd("bdelete")
	vim.cmd("vsp")
	vim.cmd("bnext")
end, { desc = "repalce current buffer with next / close current buffer" })
