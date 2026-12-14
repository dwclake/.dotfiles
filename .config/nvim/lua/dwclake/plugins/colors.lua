-- Change the theme with :lua ColorMyPencils("meh") (meh lives in colors/meh.vim).
function ColorMyPencils(color)
	color = color or "meh"
	vim.cmd.colorscheme(color)

	if color == "meh" then
		local clear = {
			"SignColumn", "StatusLine", "LineNr", "WarningMsg", "Error",
			"DiffAdd", "DiffChange", "DiffDelete", "DiffText",
			"GitSignsAdd", "GitSignsDelete", "GitSignsChange", "GitSignsChangedelete",
			"GitSignsTopdelete", "GitSignsUntracked",
			"GitSignsAddNr", "GitSignsChangeNr", "GitSignsDeleteNr", "GitSignsChangedeleteNr",
			"GitSignsTopdeleteNr", "GitSignsUntrackedNr",
			"GitSignsAddLn", "GitSignsChangeLn", "GitSignsChangedeleteLn", "GitSignsUntrackedLn",
		}
		vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
		vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
		for _, group in ipairs(clear) do
			vim.cmd(("highlight %s guibg=none ctermbg=none"):format(group))
		end
	end
end

return {
	{
		"rose-pine/neovim",
		name = "rose-pine",
		priority = 1000,
		config = function()
			require("rose-pine").setup({
				styles = {
					transparency = true,
					italic = false,
					bold = false,
				},
				highlight_groups = {
					LspInlayHint = { bg = "none" },
				},
			})
			ColorMyPencils("rose-pine")
		end,
	},
	{
		"AlexvZyl/nordic.nvim",
		lazy = true,
		-- Previous settings, kept for when you switch back:
		-- opts = {
		--     on_palette = function(palette)
		--         palette.white0 = '#d5dbeb'
		--         palette.gray5 = '#7f8ba1'
		--         palette.red.dim = '#db7f88'
		--         palette.red.base = palette.red.dim
		--         palette.red.bright = palette.red.dim
		--         palette.yellow.base = '#facd73'
		--         palette.yellow.dim = palette.yellow.base
		--         palette.orange.dim = '#8791a3' --'#e3977c'
		--         palette.orange.base = palette.orange.dim
		--         palette.cyan.dim = '#9dddee'
		--         palette.cyan.bright = palette.cyan.dim
		--         palette.cyan.base = palette.cyan.dim
		--         palette.green.bright = '#76cfb4'
		--         palette.green.dim = palette.green.bright
		--         palette.green.base = palette.green.bright
		--         palette.magenta.bright = palette.yellow.dim
		--         palette.magenta.base = palette.yellow.dim --'#a78aad'
		--         palette.magenta.dim = palette.magenta.base
		--         return palette
		--     end,
		--     bold_keywords = false,
		--     italic_comments = false,
		--     transparent_bg = true,
		--     reduce_blue = false,
		-- },
	},
}
