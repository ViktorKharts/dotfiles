return {
	{
		"folke/styler.nvim",
		event = "VeryLazy",
		config = function()
			require("styler").setup({
				colorscheme = "themeflat",
				themes = {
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
