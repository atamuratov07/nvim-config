return {
	{
		"saghen/blink.cmp",
		version = "1.*",
		dependencies = {
			"rafamadriz/friendly-snippets",
		},

		opts = {
			keymap = {
				preset = "none",
				["<C-space>"] = { "show", "hide", "fallback" },
				["<CR>"] = { "accept", "fallback" },

				["<Tab>"] = {
					function(cmp)
						if cmp.snippet_active() then
							return cmp.snippet_forward()
						elseif cmp.is_visible() then
							return cmp.select_next()
						end
					end,
					"fallback",
				},

				["<S-Tab>"] = {
					function(cmp)
						if cmp.snippet_active() then
							return cmp.snippet_backward()
						elseif cmp.is_visible() then
							return cmp.select_prev()
						end
					end,
					"fallback",
				},

				["<C-N>"] = { "scroll_documentation_up", "fallback" },
				["<C-P>"] = { "scroll_documentation_down", "fallback" },
			},

			appearance = {
				nerd_font_variant = "mono",
			},

			completion = {
				menu = {},
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 500,
					window = {},
				},
			},

			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},

			fuzzy = {
				implementation = "prefer_rust_with_warning",
			},

			signature = {
				enabled = true,
			},
		},
	},
}
