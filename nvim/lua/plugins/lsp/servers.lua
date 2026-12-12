local M = {}

local servers = {
	pyright = {
		settings = {
			python = {
				analysis = {
					typeCheckingMode = "off",
					autoSearchPaths = true,
					useLibraryCodeForTypes = true,
					diagnosticMode = "workspace",
				},
			},
		},
	},
	lua_ls = {
		settings = {
			Lua = {
				workspace = {
					checkThirdParty = false,
				},
				completion = { callSnippet = "Replace" },
				telemetry = { enable = false },
				hint = {
					enable = false,
				},
			},
		},
	},
	ts_ls = {},
	dockerls = {},
	gopls = {
		settings = {
			gopls = {
				usePlaceholders = true,
			},
		},
	},
	marksman = {},
	tailwindcss = {},
	eslint = {
		settings = {
			workingDirectory = { mode = "auto" },
		},
	},
	angularls = {},
	html = {},
}

local function lsp_attach(on_attach)
	vim.api.nvim_create_autocmd("LspAttach", {
		callback = function(args)
			local bufnr = args.buf
			local client = vim.lsp.get_client_by_id(args.data.client_id)
			on_attach(client, bufnr)
		end,
	})
end

local function lsp_capabilities()
	local capabilities = vim.lsp.protocol.make_client_capabilities()
	return require("cmp_nvim_lsp").default_capabilities(capabilities)
end

function M.setup(_)
	lsp_attach(function(client, buffer)
		-- require("plugins.lsp.format").on_attach(client, buffer)
		require("plugins.lsp.keymaps").on_attach(client, buffer)
	end)

	---@diagnostic disable-next-line: missing-fields
	require("mason-lspconfig").setup({ ensure_installed = vim.tbl_keys(servers) })
	vim.lsp.config("*", { capabilities = lsp_capabilities() })
	for name, opts in pairs(servers) do
		vim.lsp.config(name, opts)
	end
	vim.lsp.enable(vim.tbl_keys(servers))
end

return M
