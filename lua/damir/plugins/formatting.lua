return {
	{
		"stevearc/conform.nvim",

		-- Load Conform at startup so format-on-save works from the first save.
		lazy = false,

		-- Format the whole buffer in normal mode or the selection in visual mode.
		keys = {
			{
				"<leader>f",
				function()
					require("conform").format({
						async = true,
					})
				end,
				mode = { "n", "v" },
				desc = "Format buffer or selection",
			},
		},

		opts = function()
			-- Use Prettier for web-related filetypes.
			local prettier = { "prettier" }

			return {
				-- Use an LSP formatter only when no external formatter is available.
				default_format_opts = {
					lsp_format = "fallback",
				},

				-- Associate each filetype with its preferred external formatter.
				formatters_by_ft = {
					lua = { "stylua" },

					javascript = prettier,
					javascriptreact = prettier,
					typescript = prettier,
					typescriptreact = prettier,

					html = prettier,
					css = prettier,
					scss = prettier,
					less = prettier,

					json = prettier,
					jsonc = prettier,
					yaml = prettier,
					graphql = prettier,

					markdown = prettier,

					c = { "clang_format" },
					cpp = { "clang_format" },

					sh = { "shfmt" },
					bash = { "shfmt" },
				},

				-- Format synchronously before saving unless disabled globally or locally.
				format_on_save = function(bufnr)
					if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
						return
					end

					return {
						timeout_ms = 1000,
					}
				end,

				-- Report formatter failures rather than silently ignoring them.
				notify_on_error = true,

				-- Do not warn for filetypes without any available formatter.
				notify_no_formatters = false,
			}
		end,

		config = function(_, opts)
			local conform = require("conform")

			conform.setup(opts)

			-- Make the built-in gq operator use Conform.
			vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"

			-- Disable format-on-save globally, or only for this buffer with !.
			vim.api.nvim_create_user_command("FormatDisable", function(args)
				if args.bang then
					vim.b.disable_autoformat = true
				else
					vim.g.disable_autoformat = true
				end
			end, {
				desc = "Disable format-on-save",
				bang = true,
			})

			-- Re-enable format-on-save globally and for the current buffer.
			vim.api.nvim_create_user_command("FormatEnable", function()
				vim.b.disable_autoformat = false
				vim.g.disable_autoformat = false
			end, {
				desc = "Enable format-on-save",
			})
		end,
	},
}
