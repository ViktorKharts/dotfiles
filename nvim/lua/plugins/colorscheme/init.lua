return {
	{
		"folke/styler.nvim",
		event = "VeryLazy",
		config = function()
			require("styler").setup({
				colorscheme = "tokyonight",
				themes = {
					markdown = { colorscheme = "gruvbox" },
					help = { colorscheme = "gruvbox" },
					go = { colorscheme = "gruvbox" },
				},
			})
		end,
	},
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			local tokyonight = require("tokyonight")

			tokyonight.setup({
				style = "storm",
				styles = {
					comments = {
						italic = false,
					},
					keywords = {
						italic = false,
					},
				},
				on_highlights = function(hl, _)
					hl.GitGutterAdd = { fg = "#23ff36" }
					hl.GitGutterChange = { fg = "#0292fe" }
					hl.GitGutterDelete = { fg = "#ea0303" }
				end,
			})

			tokyonight.load()
		end,
	},
	{
		"ellisonleao/gruvbox.nvim",
		event = "VeryLazy",
		config = function()
			require("gruvbox").setup()
		end,
	},
}
