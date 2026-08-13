-- stylua: ignore
local headers = {
[[                                                                       
	██████   █████                   █████   █████  ███                  
 ░░██████ ░░███                   ░░███   ░░███  ░░░                   
	░███░███ ░███   ██████   ██████  ░███    ░███  ████  █████████████   
	░███░░███░███  ███░░███ ███░░███ ░███    ░███ ░░███ ░░███░░███░░███  
	░███ ░░██████ ░███████ ░███ ░███ ░░███   ███   ░███  ░███ ░███ ░███  
	░███  ░░█████ ░███░░░  ░███ ░███  ░░░█████░    ░███  ░███ ░███ ░███  
	█████  ░░█████░░██████ ░░██████     ░░███      █████ █████░███ █████ 
 ░░░░░    ░░░░░  ░░░░░░   ░░░░░░       ░░░      ░░░░░ ░░░░░ ░░░ ░░░░░ 
]],
[[
																												                       
			 ████ ██████           █████      ██                     
			███████████             █████                             
			█████████ ███████████████████ ███   ███████████   
		 █████████  ███    █████████████ █████ ██████████████   
		█████████ ██████████ █████████ █████ █████ ████ █████   
 	███████████ ███    ███ █████████ █████ █████ ████ █████  
  ██████  █████████████████████ ████ █████ █████ ████ ██████
]],
[[                                                     
	███▄    █ ▓█████  ▒█████   ██▒   █▓ ██▓ ███▄ ▄███▓ 
	██ ▀█   █ ▓█   ▀ ▒██▒  ██▒▓██░   █▒▓██▒▓██▒▀█▀ ██▒ 
 ▓██  ▀█ ██▒▒███   ▒██░  ██▒ ▓██  █▒░▒██▒▓██    ▓██░ 
 ▓██▒  ▐▌██▒▒▓█  ▄ ▒██   ██░  ▒██ █░░░██░▒██    ▒██  
 ▒██░   ▓██░░▒████▒░ ████▓▒░   ▒▀█░  ░██░▒██▒   ░██▒ 
 ░ ▒░   ▒ ▒ ░░ ▒░ ░░ ▒░▒░▒░    ░ ▐░  ░▓  ░ ▒░   ░  ░ 
 ░ ░░   ░ ▒░ ░ ░  ░  ░ ▒ ▒░    ░ ░░   ▒ ░░  ░      ░ 
		░   ░ ░    ░   ░ ░ ░ ▒       ░░   ▒ ░░      ░    
					░    ░  ░    ░ ░        ░   ░         ░    
																 ░                  
]],
[[                                                                   
 ███▄▄▄▄      ▄████████  ▄██████▄   ▄█    █▄   ▄█    ▄▄▄▄███▄▄▄▄   
 ███▀▀▀██▄   ███    ███ ███    ███ ███    ███ ███  ▄██▀▀▀███▀▀▀██▄ 
 ███   ███   ███    █▀  ███    ███ ███    ███ ███▌ ███   ███   ███ 
 ███   ███  ▄███▄▄▄     ███    ███ ███    ███ ███▌ ███   ███   ███ 
 ███   ███ ▀▀███▀▀▀     ███    ███ ███    ███ ███▌ ███   ███   ███ 
 ███   ███   ███    █▄  ███    ███ ███    ███ ███  ███   ███   ███ 
 ███   ███   ███    ███ ███    ███ ███    ███ ███  ███   ███   ███ 
 ▀█    █▀    ██████████  ▀██████▀   ▀██████▀  █▀    ▀█   ███   █▀ 
]],
}
math.randomseed(vim.uv.hrtime())
local random_header = headers[math.random(#headers)]
return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	---@type snacks.Config
	opts = {
		-- your configuration comes here
		-- or leave it empty to use the default settings
		-- refer to the configuration section below
		bigfile = { enabled = true },
		dashboard = {
			enabled = true,
			preset = {
				header = random_header,
			},
		},
		explorer = { enabled = false },
		indent = { enabled = true },
		input = { enabled = true },
		picker = { enabled = true },
		notifier = { enabled = true, timeout = 6000 },
		quickfile = { enabled = true },
		scope = { enabled = true },
		scroll = { enabled = true },
		statuscolumn = { enabled = false },
		words = { enabled = false },
		terminal = { enabled = true },
		lazygit = { configure = true },
	},
	keys = {
		{
			"<leader>t",
			function()
				Snacks.terminal()
			end,
			desc = "toggle terminal",
		},
		{
			"<leader>h",
			function()
				Snacks.notifier.show_history()
			end,
			desc = "show notification history",
		},
		{
			"<leader>G",
			function()
				Snacks.lazygit.open()
			end,
			desc = "open lazygit",
		},
	},
}
