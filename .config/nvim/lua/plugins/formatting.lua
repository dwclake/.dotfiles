return {
	{
		"stevearc/conform.nvim",
		opts = {
			formatters = {
				prettier = {
					prepend_args = {
						"--use-tabs",
						"--tab-width",
						"4",
						"--trailing-comma",
						"none",
						"--single-quote",
						"--print-width",
						"90",
						-- "--no-semi",
					},
				},
			},
		},
	},
	{
		"stevearc/conform.nvim",
		opts = function(_, opts)
			opts.formatters_by_ft = opts.formatters_by_ft or {}
			opts.formatters_by_ft.lua = nil
			opts.formatters_by_ft.sh = nil
		end,
	},
	{
		"mason.nvim",
		opts = function(_, opts)
			opts.ensure_installed = vim.tbl_filter(function(tool)
				return tool ~= "stylua" and tool ~= "shfmt"
			end, opts.ensure_installed or {})
		end,
	},
}
