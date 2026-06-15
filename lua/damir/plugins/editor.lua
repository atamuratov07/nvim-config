local mini = "nvim-mini/mini.nvim"

return {
	{
		mini,

		-- Track the current main branch; lazy-lock.json pins the installed commit.
		version = false,

		-- Load early because icons are shared by several other plugins.
		lazy = false,

		config = function()
			-- Provide icons for files, directories, filetypes, and LSP kinds.
			local icons = require("mini.icons")
			icons.setup()

			-- Support plugins that still expect the nvim-web-devicons API.
			icons.mock_nvim_web_devicons()

			-- Improve built-in around and inside text objects.
			require("mini.ai").setup({
				mappings = {
					around_text = "aa",
					inside_text = "ii",
				},
				n_lines = 500,
			})

			-- Add, delete, replace, find, and highlight surrounding characters.
			require("mini.surround").setup()

			-- Automatically insert and manage matching brackets and quotes.
			require("mini.pairs").setup()
		end,
	},

	{
		"stevearc/oil.nvim",

		-- Oil recommends normal startup loading because directory handling is difficult to lazy-load reliably.
		lazy = false,

		-- Provide file and directory icons through mini.icons.
		dependencies = {
			mini,
		},

		keys = {
			{
				"-",
				"<cmd>Oil<CR>",
				desc = "Open parent directory",
			},
			{
				"<leader>pv",
				"<cmd>Oil<CR>",
				desc = "Open file explorer",
			},
		},

		opts = {
			-- Replace netrw when opening directories through :edit or nvim .
			default_file_explorer = true,

			-- Display only icons and names instead of permanent metadata columns.
			columns = {
				"icon",
			},

			-- Permanently delete files only after confirmation.
			delete_to_trash = true,

			-- Require confirmation before filesystem operations are applied.
			skip_confirm_for_simple_edits = true,

			-- Notify attached language servers when files are renamed or moved.
			lsp_file_methods = {
				enabled = true,
				timeout_ms = 1000,

				-- Save LSP-updated buffers only when they had no unsaved changes.
				autosave_changes = "unmodified",
			},

			view_options = {
				-- Show dotfiles by default; press g. inside Oil to toggle them.
				show_hidden = true,

				-- Sort numbered filenames naturally without slowing large directories.
				natural_order = "fast",
			},
		},
	},

	{
		"mbbill/undotree",

		-- Load only when the undo-tree interface is requested.
		cmd = "UndotreeToggle",

		keys = {
			{
				"<leader>u",
				"<cmd>UndotreeToggle<CR>",
				desc = "Toggle undo tree",
			},
		},
	},
}
