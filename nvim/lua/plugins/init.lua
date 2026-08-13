return {
	{
		"ellisonleao/gruvbox.nvim",
		priority = 1000,
		config = function()
			require("gruvbox").setup({
				contrast = "soft", -- Can be "hard", "soft" or empty string
				transparent_mode = true,
			})
			vim.cmd("colorscheme gruvbox")
		end,
	},
	{
		"numToStr/Comment.nvim",
		opts = {},
	},
	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = "nvim-tree/nvim-web-devicons",
		opts = {
			options = {
				diagnostics = "nvim_lsp",
				separator_style = "slant",
				hover = {
					enabled = true,
					delay = 200,
					reveal = { "close" },
				},
			},
		},
	},
	{
		"antosha417/nvim-lsp-file-operations",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-tree.lua",
		},
		opts = {},
	},
	{
		"Civitasv/cmake-tools.nvim",
		dependencies = "nvim-lua/plenary.nvim",
		opts = {},
	},
	{ "tpope/vim-fugitive" },
	{ "tpope/vim-endwise" },
	{ "tpope/vim-eunuch" },
	{ "vim-polyglot/vim-polyglot" },
	{ "lepture/vim-jinja" },
	{
		"tpope/vim-surround",
		event = "VeryLazy",
	},
	{},
	{ "lewis6991/gitsigns.nvim" },
	{
		"catgoose/nvim-colorizer.lua",
		event = "BufReadPre",
		opts = { parsers = { css = true } },
	},
	{
		"olimorris/persisted.nvim",
		event = "BufReadPre", -- Ensure the plugin loads only when a buffer has been loaded
		opts = {
			autoload = false,
			should_save = function()
				if vim.fn.getcwd() == vim.fn.expand("~") then
					return false
				end
				local file_count = 0

				for _, buf in ipairs(vim.api.nvim_list_bufs()) do
					if
						vim.api.nvim_buf_is_valid(buf)
						and vim.bo[buf].buflisted
						and vim.bo[buf].buftype == ""
						and vim.api.nvim_buf_get_name(buf) ~= ""
					then
						file_count = 1 + file_count
					end
				end
				return file_count > 0
			end,
		},
	},
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = true,
		opts = {
			check_ts = true,
		},
	},
	{ "alec-gibson/nvim-tetris" },
}
