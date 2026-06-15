return {
	{
		"Mofiqul/vscode.nvim",
		lazy = false,
		priority = 1000,

		opts = {
			italic_comments = true,

			group_overrides = {
				WinSeparator = {
					link = "FloatBorder",
				},
			},
		},

		config = function(_, opts)
			require("vscode").setup(opts)
			vim.cmd.colorscheme("vscode")
		end,
	},

	{
		"rebelot/kanagawa.nvim",
		lazy = true,

		opts = {
			overrides = function()
				return {
					WinSeparator = {
						link = "FloatBorder",
					},
				}
			end,
		},

		config = function(_, opts)
			require("kanagawa").setup(opts)
		end,
	},
}
