return {
	{
		"rachartier/tiny-inline-diagnostic.nvim",
		event = "VeryLazy",
		priority = 1000,
		config = function()
			require("tiny-inline-diagnostic").setup({
				preset = "powerline",
				set_arrow_to_diag_color = true,
				options = {
					use_icons_from_diagnostic = true,
					softwrap = 40,
					multilines = {
						enabled = true,
						always_show = true,
					},
					override_open_float = true,
				},
			})
		end,
	},
	vim.keymap.set("n", "<leader>xn", function()
		local diag = require("tiny-inline-diagnostic")
		diag.toggle_cursor_only()
		vim.diagnostic.config({ signs = not vim.diagnostic.config().signs })
	end, { desc = "Toggle diagnostics (nagging)" }),
}
