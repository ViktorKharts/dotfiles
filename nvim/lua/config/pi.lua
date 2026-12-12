local M = {}

local model = "anthropic/claude-haiku-5-5"

local function selection()
	local mode = vim.fn.mode()
	local lines = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), { type = mode })
	vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "nx", false)
	return table.concat(lines, "\n")
end

local function open_session(message)
	vim.cmd("botright 15new")
	vim.fn.jobstart({ "pi", "--model", model, message }, { term = true })
	vim.cmd("startinsert")
end

function M.ask()
	local code = selection()
	local file = vim.fn.expand("%:p")
	local ft = vim.bo.filetype
	local context = ("File: %s\n\n```%s\n%s\n```"):format(file, ft, code)
	vim.ui.input({ prompt = "Ask pi: " }, function(question)
		if not question or question == "" then
			return
		end
		open_session(question .. "\n\n" .. context)
	end)
end

return M
