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
				-- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
				-- 'super-tab' for mappings similar to vscode (tab to accept)
				-- 'enter' for enter to accept
				-- 'none' for no mappings
				--
				-- All presets have the following mappings:
				-- C-space: Open menu or open docs if already open
				-- C-n/C-p or Up/Down: Select next/previous item
				-- C-e: Hide menu
				-- C-k: Toggle signature help (if signature.enabled = true)
				--
				-- See :h blink-cmp-config-keymap for defining your own keymap
				keymap = { preset = "enter" },

				-- (Default) Only show the documentation popup when manually triggered
				completion = { documentation = { auto_show = false } },

				-- (Default) list of enabled providers defined so that you can extend it
				-- elsewhere in your config, without redefining it, due to `opts_extend`
				sources = { default = { "lsp", "path", "snippets", "buffer" } },

				-- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
				-- You may use a lua implementation instead by using `implementation = "lua"`
				-- See the fuzzy documentation for more information
				fuzzy = { implementation = "rust" },
			},
		},
	},
	init = function()
		vim.g.coq_settings = {
			auto_start = true, -- if you want to start COQ at startup
			-- Your COQ settings here
		}
	end,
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
				"isort",
				"black",
				"stylua",
				"lua_ls",
				"clangd",
				"cpplint",
				"prettier",
				"html-lsp",
				"checkmake",
				"cmakelint",
				"sqlfluff",
				"pyright",
				"typescript-language-server",
				"css-lsp",
				"jinja-lsp",
				"djlint",
				"bash-language-server",
				-- "ansible-language-server",
				-- "ansible-lint"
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
		vim.lsp.config("pyright", blink.get_lsp_capabilities())
		vim.lsp.enable("pyright")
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
		-- vim.lsp.config("ansible-language-server", coq.lsp_ensure_capabilities())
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

		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspConfig", {}),
			callback = function(ev)
				-- Enable completion triggered by <c-x><c-o>
				vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

				-- Buffer local mappings.
				-- See `:help vim.lsp.*` for documentation on any of the below functions
				local opts = { buffer = ev.buf }
				vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
				vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
				vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
				vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
				vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
				vim.keymap.set("n", "<space>wa", vim.lsp.buf.add_workspace_folder, opts)
				vim.keymap.set("n", "<space>wr", vim.lsp.buf.remove_workspace_folder, opts)
				vim.keymap.set("n", "<space>wl", function()
					print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
				end, opts)
				vim.keymap.set("n", "<space>D", vim.lsp.buf.type_definition, opts)
				vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, opts)
				vim.keymap.set({ "n", "v" }, "<space>ca", vim.lsp.buf.code_action, opts)
				vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
				vim.keymap.set("n", "<space>f", require("conform").format, opts)
			end,
		})
	end,
}
