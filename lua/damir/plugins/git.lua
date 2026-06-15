return {
	{
		"lewis6991/gitsigns.nvim",

		-- Load when opening an existing file or creating a new one.
		event = {
			"BufReadPre",
			"BufNewFile",
		},

		opts = {
			on_attach = function(bufnr)
				local gitsigns = require("gitsigns")

				local function map(mode, lhs, rhs, desc)
					vim.keymap.set(mode, lhs, rhs, {
						buffer = bufnr,
						desc = desc,
					})
				end

				-- Move to the next Git hunk while preserving native diff navigation.
				map("n", "]c", function()
					if vim.wo.diff then
						vim.cmd.normal({ "]c", bang = true })
					else
						gitsigns.nav_hunk("next")
					end
				end, "Git: Next hunk")

				-- Move to the previous Git hunk while preserving native diff navigation.
				map("n", "[c", function()
					if vim.wo.diff then
						vim.cmd.normal({ "[c", bang = true })
					else
						gitsigns.nav_hunk("prev")
					end
				end, "Git: Previous hunk")

				-- Stage the hunk under the cursor.
				map("n", "<leader>hs", gitsigns.stage_hunk, "Git: Stage hunk")

				-- Stage the visually selected part of a hunk.
				map("x", "<leader>hs", function()
					gitsigns.stage_hunk({
						vim.fn.line("."),
						vim.fn.line("v"),
					})
				end, "Git: Stage selected hunk")

				-- Discard the hunk under the cursor.
				map("n", "<leader>hr", gitsigns.reset_hunk, "Git: Reset hunk")

				-- Discard the visually selected part of a hunk.
				map("x", "<leader>hr", function()
					gitsigns.reset_hunk({
						vim.fn.line("."),
						vim.fn.line("v"),
					})
				end, "Git: Reset selected hunk")

				-- Stage every change in the current buffer.
				map("n", "<leader>hS", gitsigns.stage_buffer, "Git: Stage buffer")

				-- Discard every unstaged change in the current buffer.
				map("n", "<leader>hR", gitsigns.reset_buffer, "Git: Reset buffer")

				-- Preview the current hunk in a floating window.
				map("n", "<leader>hp", gitsigns.preview_hunk, "Git: Preview hunk")

				-- Show complete blame information for the current line.
				map("n", "<leader>hb", function()
					gitsigns.blame_line({ full = true })
				end, "Git: Blame line")

				-- Compare the current buffer against the Git index.
				map("n", "<leader>hd", gitsigns.diffthis, "Git: Diff against index")

				-- Compare the current buffer against the previous commit.
				map("n", "<leader>hD", function()
					gitsigns.diffthis("~")
				end, "Git: Diff against previous commit")

				-- Select the current Git hunk as a text object.
				map({ "o", "x" }, "ih", gitsigns.select_hunk, "Git: Select hunk")
			end,
		},
	},

	{
		"tpope/vim-fugitive",

		-- Load Fugitive when one of its main commands is used.
		cmd = {
			"Git",
			"G",
			"Gedit",
			"Gread",
			"Gwrite",
			"Gdiffsplit",
			"Gvdiffsplit",
			"Ggrep",
			"GBrowse",
		},

		keys = {
			{
				"<leader>gs",
				"<cmd>Git<CR>",
				desc = "Git status",
			},
		},
	},
}
