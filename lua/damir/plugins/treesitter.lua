return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",

		config = function()
			local treesitter = require("nvim-treesitter")

			-- Install the parsers you definitely want available from the start.
			local parsers = {
				"bash",
				"c",
				"cpp",
				"css",
				"diff",
				"html",
				"javascript",
				"json",
				"lua",
				"luadoc",
				"markdown",
				"markdown_inline",
				"query",
				"tsx",
				"typescript",
				"vim",
				"vimdoc",
			}

			treesitter.install(parsers)

			local function treesitter_try_attach(buf, language)
				-- Load the parser if it exists.
				if not vim.treesitter.language.add(language) then
					return
				end

				-- Start Treesitter highlighting/features for this buffer.
				vim.treesitter.start(buf, language)

				-- Enable Treesitter indentation only if this language has indent queries.
				local has_indent_query = vim.treesitter.query.get(language, "indents") ~= nil

				if has_indent_query then
					vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end

			local available_parsers = treesitter.get_available()

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("damir-treesitter", { clear = true }),
				callback = function(args)
					local buf = args.buf
					local filetype = args.match

					local language = vim.treesitter.language.get_lang(filetype)
					if not language then
						return
					end

					local installed_parsers = treesitter.get_installed("parsers")

					if vim.tbl_contains(installed_parsers, language) then
						treesitter_try_attach(buf, language)
					elseif vim.tbl_contains(available_parsers, language) then
						treesitter.install(language):await(function()
							treesitter_try_attach(buf, language)
						end)
					else
						treesitter_try_attach(buf, language)
					end
				end,
			})
		end,
	},
}
