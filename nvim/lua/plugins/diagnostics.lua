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
					override_open_float = true,
				},
			})
		end,
	},
	vim.keymap.set("n", "<leader>xn", "<cmd>TinyInlineDiag toggle<cr>", { desc = "Toggle diagnostics (nagging)" }),
}
