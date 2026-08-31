local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Create a named group so these autocommands can be cleared/reloaded safely.
local general = augroup("damir-general-autocmds", { clear = true })

-- Briefly highlight text after yanking it.
autocmd("TextYankPost", {
	group = general,
	desc = "Highlight yanked text",
	callback = function()
		local on_yank = vim.hl and vim.hl.on_yank or vim.highlight.on_yank
		on_yank()
	end,
})

-- Automatically resize splits when the Neovim window is resized.
autocmd("VimResized", {
	group = general,
	desc = "Resize splits on window resize",
	callback = function()
		vim.cmd("tabdo wincmd =")
	end,
})

-- Create missing parent directories before saving a new file.
autocmd("BufWritePre", {
	group = general,
	desc = "Create parent directories before saving",
	callback = function(event)
		local file = event.match

		if file == "" or file:match("^%w%w+://") then
			return
		end

		local dir = vim.fn.fnamemodify(file, ":p:h")

		if vim.fn.isdirectory(dir) == 0 then
			vim.fn.mkdir(dir, "p")
		end
	end,
})

-- Close temporary/help-like windows with q.
autocmd("FileType", {
	group = general,
	desc = "Close temporary windows with q",
	pattern = {
		"help",
		"man",
		"qf",
		"lspinfo",
		"checkhealth",
		"notify",
	},
	callback = function(event)
		vim.keymap.set("n", "q", "<cmd>close<CR>", {
			buffer = event.buf,
			silent = true,
			desc = "Close window",
		})
	end,
})

-- Allow normal :w on git's interactive-add hunk-edit temp file
autocmd({ "BufReadPost", "BufNewFile" }, {
	pattern = "*addp-hunk-edit.diff",
	callback = function()
		vim.bo.buftype = ""
		vim.bo.readonly = false
		vim.bo.modifiable = true
	end,
	desc = "Allow normal :w on git's interactive-add hunk-edit temp file",
})
