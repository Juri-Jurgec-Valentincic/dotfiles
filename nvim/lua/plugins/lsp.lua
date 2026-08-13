return {
	sql = { "sqlfluff" },
	"williamboman/mason-lspconfig.nvim",
	-- REQUIRED: for native Neovim LSP integration
	lazy = false, -- REQUIRED: tell lazy.nvim to start this plugin at startup
	dependencies = {
		{ "williamboman/mason.nvim" },
		{ "neovim/nvim-lspconfig" },
		{ "WhoIsSethDaniel/mason-tool-installer.nvim" },
		{ "nanotee/sqls.nvim" },
		{
			"saghen/blink.cmp",
			dependencies = {
				"saghen/blink.lib",
				-- optional: provides snippets for the snippet source
				"rafamadriz/friendly-snippets",
			},
			build = function()
				-- build the fuzzy matcher, optionally add a timeout to `pwait(timeout_ms)`
				-- you can use `gb` in `:Lazy` to rebuild the plugin as needed
				require("blink.cmp").build():pwait()
			end,

			---@module 'blink.cmp'
			---@type blink.cmp.Config
			opts = {
				keymap = {
					preset = "enter",
					["<Tab>"] = { "snippet_forward", "select_next", "fallback" },
					["<S-Tab>"] = { "snippet_backward", "select_prev", "fallback" },
				},

				completion = {
					documentation = { auto_show = true, auto_show_delay_ms = 300 },
					accept = { auto_brackets = { enabled = true } },
					menu = { draw = { treesitter = { "lsp" } }, max_height = 20 },
				},
				sources = { default = { "lsp", "path", "snippets", "buffer" } },
				fuzzy = { implementation = "rust" },
			},
		},
	},
	config = function()
		require("mason").setup({
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		})
		require("mason-lspconfig").setup()
		require("mason-tool-installer").setup({
			ensure_installed = {
				"clang-format",
				"ruff",
				"stylua",
				"lua_ls",
				"clangd",
				"cpplint",
				"prettier",
				"html-lsp",
				"checkmake",
				"cmakelint",
				"sqlfluff",
				"basedpyright",
				"typescript-language-server",
				"css-lsp",
				"jinja-lsp",
				"djlint",
				"bash-language-server",
				"awk-language-server",
				"ansible-language-server",
				"ansible-lint",
				"beautysh",
			},
			auto_update = true,
		})
		local blink = require("blink.cmp")
		-- Lua ls setup
		vim.lsp.config(
			"lua_ls",
			blink.get_lsp_capabilities({
				on_init = function(client)
					if client.workspace_folders then
						local path = client.workspace_folders[1].name
						if vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc") then
							return
						end
					end

					client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua, {
						runtime = {
							-- Tell the language server which version of Lua you're using
							-- (most likely LuaJIT in the case of Neovim)
							version = "LuaJIT",
						},
						-- Make the server aware of Neovim runtime files
						workspace = {
							checkThirdParty = false,
							library = {
								vim.env.VIMRUNTIME,
								-- Depending on the usage, you might want to add additional paths here.
								-- "${3rd}/luv/library"
								-- "${3rd}/busted/library",
							},
							-- or pull in all of 'runtimepath'. NOTE: this is a lot slower and will cause issues when working on your own configuration (see https://github.com/neovim/nvim-lspconfig/issues/3189)
							-- library = vim.api.nvim_get_runtime_file("", true)
						},
					})
				end,
				settings = {
					Lua = {},
				},
			})
		)
		vim.lsp.enable("lua_ls")
		vim.lsp.config("clangd", blink.get_lsp_capabilities())
		vim.lsp.enable("clangd")
		vim.lsp.config("basedpyright", blink.get_lsp_capabilities())
		vim.lsp.enable("basedpyright")
		vim.lsp.config("html", blink.get_lsp_capabilities())
		vim.lsp.enable("html")
		vim.lsp.config("ts_ls", blink.get_lsp_capabilities())
		vim.lsp.enable("ts_ls")
		vim.lsp.config("cssls", blink.get_lsp_capabilities())
		vim.lsp.enable("cssls")
		vim.lsp.config("jinja_lsp", blink.get_lsp_capabilities())
		vim.lsp.enable("jinja_lsp")
		vim.lsp.config("bash-language-server", blink.get_lsp_capabilities())
		vim.lsp.enable("bash-language-server")
		vim.lsp.config("awk-language-server", blink.get_lsp_capabilities())
		vim.lsp.enable("awk-language-server")
		vim.lsp.config("ansible-language-server", blink.get_lsp_capabilities())
		vim.lsp.enable("ansible-language-server")
		vim.lsp.config(
			"sqls",
			blink.get_lsp_capabilities({
				on_attach = function(client, bufnr)
					require("sqls").on_attach(client, bufnr) -- require sqls.nvim
				end,
				settings = {
					sqls = {
						connections = {
							{
								driver = "postgresql",
								dataSourceName = "host=127.0.0.1 port=5432 user=postgres password=postgres dbname=dev sslmode=disable",
							},
						},
					},
				},
			})
		)
		vim.lsp.enable("sqls")
		vim.lsp.config("*", {
			capabilities = require("nvim-file-operations.config").default_capabilities(),
		})

		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspConfig", {}),
			callback = function(ev)
				-- Enable completion triggered by <c-x><c-o>
				vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

				-- Buffer local mappings.
				-- See `:help vim.lsp.*` for documentation on any of the below functions
				local opts = { buffer = ev.buf }
				vim.keymap.set(
					"n",
					"<leader>lD",
					vim.lsp.buf.declaration,
					{ buffer = ev.buf, desc = "lsp go to dscleration" }
				)
				vim.keymap.set(
					"n",
					"<leader>ld",
					vim.lsp.buf.definition,
					{ buffer = ev.buf, desc = "lsp go to definition" }
				)
				vim.keymap.set("n", "ld", vim.lsp.buf.hover, { desc = "LSP Show documentation" })
				vim.keymap.set("n", "<leader>li", vim.lsp.buf.implementation, { desc = "lsp go to implemntation" })
				vim.keymap.set("n", "<leader>ll", vim.lsp.buf.implementation, { desc = "force open lsp completion" })
				vim.keymap.set("n", "<leader>lh", vim.lsp.buf.signature_help, { desc = "lsp show signature help" })
				vim.keymap.set("n", "<leader>lr", vim.lsp.buf.references, { desc = "lsp show references" })
				vim.keymap.set("n", "<space>wa", vim.lsp.buf.add_workspace_folder, { desc = "lsp add buf to worspace" })
				vim.keymap.set(
					"n",
					"<space>wr",
					vim.lsp.buf.remove_workspace_folder,
					{ desc = "lsp remove buf from workspace:" }
				)
				vim.keymap.set("n", "<leader>wl", function()
					print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
				end, opts)
				vim.keymap.set("n", "<space>lD", vim.lsp.buf.type_definition, { desc = "LSP type_definition" })
				vim.keymap.set("n", "<space>lr", vim.lsp.buf.rename, { desc = "LSP rename" })
				vim.keymap.set({ "n", "v" }, "<space>la", vim.lsp.buf.code_action, { desc = "LSP code actions" })
				vim.keymap.set("n", "<space>lR", function()
					vim.cmd("checktime")
					vim.cmd("lsp restart")
				end, { desc = "LSP restart" })
			end,
		})
		vim.diagnostic.config({
			virtual_lines = false,
			virtual_text = false,
			underline = false,
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = "󰅚",
					[vim.diagnostic.severity.WARN] = "󰀪",
					[vim.diagnostic.severity.HINT] = "󰌶",
					[vim.diagnostic.severity.INFO] = "󰋽",
				},
			},
		})
	end,
}
