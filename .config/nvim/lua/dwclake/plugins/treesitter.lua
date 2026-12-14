-- nvim-treesitter's main branch: it only installs parsers. Highlighting is
-- Neovim's own, started below for every filetype that has a parser.
local ensure_installed = {
	"c", "cpp", "rust", "go", "ocaml", "javascript", "typescript", "html", "css",
	"json", "lua", "zig", "elixir", "erlang", "eex", "heex",
}

return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			local ts = require("nvim-treesitter")
			ts.install(ensure_installed)

			local available = {}
			for _, lang in ipairs(ts.get_available()) do
				available[lang] = true
			end

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("dwclake_treesitter", { clear = true }),
				callback = function(event)
					local lang = vim.treesitter.language.get_lang(event.match)
					if not lang then
						return
					end
					-- auto_install: fetch a missing parser the first time its filetype opens.
					if available[lang] and not vim.list_contains(ts.get_installed(), lang) then
						ts.install({ lang }):await(vim.schedule_wrap(function()
							if vim.api.nvim_buf_is_valid(event.buf) then
								pcall(vim.treesitter.start, event.buf, lang)
							end
						end))
						return
					end
					pcall(vim.treesitter.start, event.buf, lang)
				end,
			})
		end,
	},
	{ "windwp/nvim-ts-autotag", opts = {} },
}
