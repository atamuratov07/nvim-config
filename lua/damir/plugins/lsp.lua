return {
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			{ "mason-org/mason.nvim", opts = {} },
			{
				"mason-org/mason-lspconfig.nvim",
				opts = {
					ensure_installed = {
						"lua_ls",
						"vtsls",
						"html",
						"cssls",
						"jsonls",
						"tailwindcss",
						"eslint",
						"gopls",
					},
					automatic_enable = false,
				},
			},
			{
				"WhoIsSethDaniel/mason-tool-installer.nvim",
				dependencies = {
					"mason-org/mason.nvim",
				},
				opts = {
					ensure_installed = {
						"stylua",
						"prettier",
						"clang-format",
						"shfmt",
					},
					auto_update = false,
					run_on_start = true,
					start_delay = 3000,
				},
			},
			{ "j-hui/fidget.nvim", opts = {} },
			"saghen/blink.cmp",
		},
		config = function()
			vim.diagnostic.config({
				update_in_insert = false,
				severity_sort = true,
				float = {
					border = "rounded",
					source = "if_many",
				},
				underline = {
					severity = vim.diagnostic.severity.WARN,
				},
				virtual_text = true,
			})

			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("damir-lsp-attach", { clear = true }),
				callback = function(event)
					local map = function(keys, func, desc, mode)
						mode = mode or "n"
						vim.keymap.set(mode, keys, func, {
							buffer = event.buf,
							desc = "LSP: " .. desc,
						})
					end

					map("gD", vim.lsp.buf.declaration, "Go to declaration")
					map("<leader>rn", vim.lsp.buf.rename, "Rename")
					map("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "x" })
					map("K", vim.lsp.buf.hover, "Hover documentation")

					local client = vim.lsp.get_client_by_id(event.data.client_id)

					if client and client:supports_method("textDocument/documentHighlight", event.buf) then
						local group = vim.api.nvim_create_augroup("damir-lsp-highlight", { clear = false })

						vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
							buffer = event.buf,
							group = group,
							callback = vim.lsp.buf.document_highlight,
						})

						vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
							buffer = event.buf,
							group = group,
							callback = vim.lsp.buf.clear_references,
						})

						vim.api.nvim_create_autocmd("LspDetach", {
							group = vim.api.nvim_create_augroup("damir-lsp-detach", { clear = true }),
							callback = function(detach_event)
								vim.lsp.buf.clear_references()
								vim.api.nvim_clear_autocmds({
									group = "damir-lsp-highlight",
									buffer = detach_event.buf,
								})
							end,
						})
					end

					if client and client:supports_method("textDocument/inlayHint", event.buf) then
						map("<leader>th", function()
							vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({
								bufnr = event.buf,
							}))
						end, "Toggle inlay hints")
					end
				end,
			})

			local servers = {
				lua_ls = {
					settings = {
						Lua = {
							runtime = {
								version = "LuaJIT",
							},
							diagnostics = {
								globals = { "vim" },
							},
							workspace = {
								checkThirdParty = false,
								library = vim.api.nvim_get_runtime_file("", true),
							},
							format = {
								enable = false,
							},
						},
					},
				},

				vtsls = {},

				html = {},

				cssls = {},

				jsonls = {},

				tailwindcss = {},

				eslint = {},

				gopls = {
					gopls = {
						analyses = { unusedparams = true },
						staticcheck = true,
					},
				},
			}

			for server_name, server_config in pairs(servers) do
				server_config.capabilities = require("blink.cmp").get_lsp_capabilities(server_config.capabilities)

				vim.lsp.config(server_name, server_config)
				vim.lsp.enable(server_name)
			end
		end,
	},
}
