-- The shared mini.nvim plugin is configured in editor.lua.
local mini = "nvim-mini/mini.nvim"

return {
	{
		"folke/which-key.nvim",

		-- Load after startup because keymap hints are not needed for initial rendering.
		event = "VeryLazy",

		-- Ensure mini.icons is configured before Which-key initializes.
		dependencies = {
			mini,
		},

		-- Use the maintained defaults, including the normal popup delay.
		opts = {},
	},

	{
		"folke/todo-comments.nvim",

		-- Load when an ordinary file is opened or created.
		event = {
			"BufReadPost",
			"BufNewFile",
		},

		-- Provide utility functions used for project-wide TODO searching.
		dependencies = {
			"nvim-lua/plenary.nvim",
		},

		opts = {
			-- Highlight TODO keywords without adding more sign-column icons.
			signs = false,
		},
	},

	{
		"nvim-lualine/lualine.nvim",

		-- Ensure the mini.icons compatibility provider exists before Lualine starts.
		dependencies = {
			mini,
		},

		opts = {
			options = {
				-- Display filetype and status icons through mini.icons.
				icons_enabled = true,

				-- Derive statusline colors from the active colorscheme.
				theme = "auto",

				-- Use one statusline for the entire Neovim instance.
				globalstatus = true,

				-- Remove separators between components inside each section.
				component_separators = "",

				-- Remove Powerline-style separators between major sections.
				section_separators = "",
			},

			-- Improve Lualine output inside supported special buffers.
			extensions = {
				"fugitive",
				"oil",
				"lazy",
				"mason",
				"quickfix",
			},
		},
	},

	{
		"lukas-reineke/indent-blankline.nvim",
		event = {
			"BufReadPost",
			"BufNewFile",
		},
		main = "ibl",

		opts = {
			indent = {
				-- Draw the guide at the left edge of the indentation cell.
				char = "▏",
				tab_char = "▏",
			},

			scope = {
				enabled = true,

				-- Keep the active scope guide left-aligned as well.
				char = "▏",

				show_start = false,
				show_end = false,
			},

			exclude = {
				filetypes = {
					"help",
					"lazy",
					"mason",
					"oil",
				},

				buftypes = {
					"terminal",
					"nofile",
					"quickfix",
					"prompt",
				},
			},
		},
	},
	{
		"HiPhish/rainbow-delimiters.nvim",
		event = { "BufReadPost", "BufNewFile" },

		init = function()
			vim.g.rainbow_delimiters = {
				query = {
					[""] = "rainbow-delimiters",
					javascript = "rainbow-parens",
					typescript = "rainbow-parens",
					tsx = "rainbow-parens",
				},

				highlight = {
					"RainbowDelimiterYellow",
					"RainbowDelimiterViolet",
					"RainbowDelimiterBlue",
				},
			}
		end,

		config = function()
			local function set_colors()
				vim.api.nvim_set_hl(0, "RainbowDelimiterYellow", {
					fg = "#FFD700",
				})
				vim.api.nvim_set_hl(0, "RainbowDelimiterViolet", {
					fg = "#DA70D6",
				})
				vim.api.nvim_set_hl(0, "RainbowDelimiterBlue", {
					fg = "#179FFF",
				})
			end

			vim.api.nvim_create_autocmd("ColorScheme", {
				group = vim.api.nvim_create_augroup("rainbow-delimiter-colors", { clear = true }),
				callback = set_colors,
			})

			set_colors()
		end,
	},
}
