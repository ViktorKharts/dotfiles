return {
	{
		"folke/styler.nvim",
		event = "VeryLazy",
		config = function()
			require("styler").setup({
				colorscheme = "themeflat",
				themes = {
					markdown = { colorscheme = "gruvbox" },
					help = { colorscheme = "gruvbox" },
					go = { colorscheme = "gruvbox" },
				},
			})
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
