return {
	{
		"airblade/vim-gitgutter",
		event = "VeryLazy",
		config = function()
			local keymap = vim.keymap.set

			keymap("n", "<leader>gg", "<cmd>GitGutterToggle<cr>", { desc = "Toggle Gitgutter" })
		end,
	},
	{
		"f-person/git-blame.nvim",
		opts = {
			enabled = true,
			message_template = "• <author> • <date> • <summary> •",
			date_format = "%m-%d-%Y %H:%M:%S",
			virtual_text_column = 1,
		},
		keys = {
			{ "<leader>gb", "<cmd>GitBlameToggle<cr>", desc = "Toggle GitBlame" },
			{ "<leader>gu", "<cmd>GitBlameCopyCommitURL<cr>", desc = "Copy Commit URL" },
			{ "<leader>gf", "<cmd>GitBlameCopyFileURL<cr>", desc = "Copy File URL" },
			{ "<leader>gS", "<cmd>GitBlameCopySHA<cr>", desc = "Copy Commit SHA" },
		},
	},
	{
		"ruifm/gitlinker.nvim",
		event = "BufReadPre",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {
			mappings = "<leader>gl",
		},
	},
}
