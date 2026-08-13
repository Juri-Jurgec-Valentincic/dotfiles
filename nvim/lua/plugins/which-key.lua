return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "modern",
		triggers = {},
	},
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({})
			end,
			desc = "Show keymaps (which-key)",
		},
	},
	config = function(_, opts)
		local wk = require("which-key")
		wk.setup(opts)
		wk.add({
			{ "<leader>l", group = "LSP" },
			{ "<leader>f", group = "Telescope file search" },
			{ "<leader>w", group = "LSP workspaces" },
			{ "<leader>x", group = "Trouble diagnostics" },
			{ "<leader>q", group = "quit /' quose buffers" },
		})
	end,
}
