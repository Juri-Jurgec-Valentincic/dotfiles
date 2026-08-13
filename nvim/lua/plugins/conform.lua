return {
	"stevearc/conform.nvim",
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			cpp = { "clang-format" },
			c = { "clang-format" },
			python = { "ruff" },
			javascript = { "prettier" },
			css = { "prettier" },
			html = { "prettier" },
			markdown = { "prettier" },
			typescript = { "prettier" },
			json = { "prettier" },
			htmldjango = { "prettier" },
			yaml = { "prettier" },
			sql = { "sqlfluff" },
			jinja = { "djlint" },
			scss = { "prettier" },
			bash = { "beuatysh" },
		},
		format_on_save = {
			-- These options will be passed to conform.format()
			timeout_ms = 1000,
			lsp_format = "fallback",
		},
	},
	keys = {
		{
			"<leader>=",
			function()
				require("conform").format()
			end,
			desc = "format current buffer, = tko k OG vim format",
		},
	},
}
