return {
	{
		"ruka-lang/ruka.nvim",
		ft = "ruka",
		build = function()
			require("ruka").build()
		end,
		config = function()
			require("ruka").setup({
				inlay_hints = {
					-- show hints in Ruka buffers
					enabled = true,
					-- `: int` after a name declared without a type
					types = true,
					-- `: int` after a parameter written without a type
					parameter_types = true,
					-- `: int` after a name a pattern binds, as in `some(count)`
					patterns = true,
					-- `x:` before an argument, unless the argument already has that name
					parameter_names = false
				}
			})
		end
	},
}
