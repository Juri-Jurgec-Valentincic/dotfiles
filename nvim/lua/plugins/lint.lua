return {
	"mfussenegger/nvim-lint",
	event = {
		"BufReadPre",
		"BufNewFile",
	},
	config = function()
		require("lint").linters_by_ft = {
			cpp = { "cpplint", "trivy" },
			c = { "trivy" },
			python = { "bandit", "ruff" },
			make = { "checkmake" },
			cmake = { "cmakelint" },
			jinja = { "djlint" },
		}
		vim.api.nvim_create_autocmd({ "BufWritePost" }, {
			callback = function()
				require("lint").try_lint()
			end,
		})
	end,
}
