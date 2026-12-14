-- Servers Mason installs. mason-lspconfig enables every server Mason has installed.
local ensure_installed = {
	"clangd",
	"gopls",
	"ocamllsp",
	"svelte",
	"ts_ls",
	"tailwindcss",
	"cssls",
	"eslint",
	"rust_analyzer",
	"zls",
}

-- Servers installed outside Mason: enabled only when their binary is on the machine.
local external = {
	elixirls = "elixir-ls",
	sourcekit = "sourcekit-lsp",
	crystalline = "/opt/homebrew/bin/crystalline",
	gleam = "gleam",
}

local function configure_servers()
	vim.lsp.config("gopls", {
		settings = {
			gopls = { templateExtensions = { "tmpl" } },
		},
	})
	vim.lsp.config("sourcekit", {
		filetypes = { "swift" },
	})
	vim.lsp.config("crystalline", {
		cmd = { "/opt/homebrew/bin/crystalline" },
	})
	vim.lsp.config("cssls", {
		settings = {
			css = { lint = { unknownAtRules = "ignore" } },
			scss = { lint = { unknownAtRules = "ignore" } },
			less = { lint = { unknownAtRules = "ignore" } },
		},
	})

	for server, binary in pairs(external) do
		if vim.fn.executable(binary) == 1 then
			vim.lsp.enable(server)
		end
	end
end

local function setup_keymaps()
	vim.api.nvim_create_autocmd("LspAttach", {
		group = vim.api.nvim_create_augroup("dwclake_lsp", { clear = true }),
		callback = function(event)
			local opts = { buffer = event.buf, remap = false }

			vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
			vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, opts)
			vim.keymap.set("n", "<leader>vws", function() vim.lsp.buf.workspace_symbol() end, opts)
			vim.keymap.set("n", "gl", function() vim.diagnostic.open_float() end, opts)
			vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = 1, float = true }) end, opts)
			vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = -1, float = true }) end, opts)
			vim.keymap.set("n", "<leader>c", function() vim.lsp.buf.code_action() end, opts)
			vim.keymap.set("n", "<leader>rr", function() vim.lsp.buf.references() end, opts)
			vim.keymap.set("n", "<leader>rn", function() vim.lsp.buf.rename() end, opts)
			vim.keymap.set("i", "<C-h>", function() vim.lsp.buf.signature_help() end, opts)
		end,
	})
end

local function setup_completion()
	local cmp = require("cmp")
	local luasnip = require("luasnip")
	local cmp_select = { behavior = cmp.SelectBehavior.Select }
	local bordered = {
		winhighlight = "Normal:Normal,FloatBorder:Normal,CursorLine:Visual,Search:None",
		col_offset = -3,
		side_padding = 0,
	}

	cmp.setup({
		snippet = {
			expand = function(args)
				luasnip.lsp_expand(args.body)
			end,
		},
		mapping = cmp.mapping.preset.insert({
			["<C-p>"] = cmp.mapping.select_prev_item(cmp_select),
			["<C-n>"] = cmp.mapping.select_next_item(cmp_select),
			["<Return>"] = cmp.mapping.confirm({ select = false }),
			["<C-Space>"] = cmp.mapping.complete(),
			["<Tab>"] = cmp.mapping(function(fallback)
				if vim.b._copilot_suggestion ~= nil then
					vim.fn.feedkeys(vim.api.nvim_replace_termcodes(vim.fn["copilot#Accept"](), true, true, true), "")
				elseif luasnip.expand_or_jumpable() then
					luasnip.expand_or_jump()
				else
					fallback()
				end
			end, { "i", "s" }),
		}),
		sources = {
			{ name = "nvim_lsp" },
			{ name = "luasnip" },
			{ name = "path" },
			{ name = "buffer" },
		},
		window = {
			completion = cmp.config.window.bordered(bordered),
			documentation = cmp.config.window.bordered(bordered),
		},
	})
end

return {
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"mason-org/mason.nvim",
			"mason-org/mason-lspconfig.nvim",
			"hrsh7th/nvim-cmp",
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-nvim-lua",
			"saadparwaiz1/cmp_luasnip",
			{ "L3MON4D3/LuaSnip", version = "v2.*" },
		},
		config = function()
			-- Advertise nvim-cmp's completion capabilities to every server.
			vim.lsp.config("*", {
				capabilities = require("cmp_nvim_lsp").default_capabilities(),
			})

			configure_servers()

			require("mason").setup({})
			require("mason-lspconfig").setup({
				ensure_installed = ensure_installed,
			})

			setup_keymaps()
			setup_completion()
		end,
	},
}
