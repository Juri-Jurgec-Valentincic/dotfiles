local delete_buffer = function(prompt_bufnr)
	local action_state = require("telescope.actions.state")
	local picker = action_state.get_current_picker(prompt_bufnr)
	local entry = action_state.get_selected_entry()

	if not entry or not entry.bufnr then
		return
	end

	picker:delete_selection(function()
		vim.api.nvim_buf_delete(entry.bufnr, { force = false })
	end)
end
return {
	"nvim-telescope/telescope.nvim",
	version = "*",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release",
		},
		"nvim-tree/nvim-web-devicons",
		"gbrlsnchs/telescope-lsp-handlers.nvim",
	},
	config = function()
		local telescope = require("telescope")
		local actions = require("telescope.actions")
		telescope.setup({
			pickers = {
				buffers = {
					mappings = {
						i = {
							["<C-d>"] = delete_buffer,
						},
						n = {
							["d"] = delete_buffer,
							["<C-d>"] = delete_buffer,
						},
					},
				},
			},
		})
		telescope.load_extension("persisted")
		telescope.load_extension("lsp_handlers")
	end,
	keys = {
		{ "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Telescope find files" } },
		{ "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Telescope live grep" } },
		{ "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Telescope buffers" } },
		{ "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Telescope help tags" } },
		{ "<leader>l", "<cmd>Telescope persisted<cr>", { desc = "l as in load<cr>" } },
	},
}
