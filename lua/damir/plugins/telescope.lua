return {
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{
				"nvim-telescope/telescope-fzf-native.nvim",
				build = "make",
				cond = function()
					return vim.fn.executable("make") == 1
				end,
			},
			"nvim-telescope/telescope-ui-select.nvim",
		},
		config = function()
			local telescope = require("telescope")
			local builtin = require("telescope.builtin")

			telescope.setup({
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown(),
					},
				},
			})

			pcall(telescope.load_extension, "fzf")
			pcall(telescope.load_extension, "ui-select")

			vim.keymap.set("n", "<leader>sk", builtin.keymaps, { desc = "Search keymaps" })

			vim.keymap.set("n", "<leader>sf", builtin.find_files, { desc = "Search files" })
			vim.keymap.set("n", "<leader>sg", builtin.git_files, { desc = "Search Git files" })

			vim.keymap.set("n", "<leader>sl", builtin.live_grep, { desc = "Live grep" })
			vim.keymap.set("n", "<leader>sw", builtin.grep_string, { desc = "Search word under cursor" })

			vim.keymap.set("n", "<leader>sd", builtin.diagnostics, { desc = "Search diagnostics" })
			vim.keymap.set("n", "<leader>sr", builtin.resume, { desc = "Resume search" })
			vim.keymap.set("n", "<leader><leader>", builtin.buffers, { desc = "Search buffers" })

			vim.keymap.set("n", "/", function()
				builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
					winblend = 10,
					previewer = false,
				}))
			end, { desc = "Search in current buffer" })
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("damir-telescope-lsp-attach", {
					clear = true,
				}),

				callback = function(event)
					local map = function(keys, picker, desc)
						vim.keymap.set("n", keys, picker, {
							buffer = event.buf,
							desc = "LSP: " .. desc,
						})
					end

					map("gd", builtin.lsp_definitions, "Go to definition")
					map("gr", builtin.lsp_references, "Go to references")
					map("gI", builtin.lsp_implementations, "Go to implementation")
					map("<leader>D", builtin.lsp_type_definitions, "Type definition")
				end,
			})
		end,
	},
}
