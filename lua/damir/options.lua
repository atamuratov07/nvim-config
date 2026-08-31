-- Define the main keymap prefix.
vim.g.mapleader = " "

-- Define the filetype-local keymap prefix.
vim.g.maplocalleader = " "

-- Show absolute line numbers.
vim.opt.number = true

-- Show line numbers relative to the cursor.
vim.opt.relativenumber = true

-- Enable mouse support.
vim.opt.mouse = "a"

-- Hide the default mode text.
vim.opt.showmode = false

-- Preserve indentation on visually wrapped lines.
vim.opt.breakindent = true

-- Enable folding capability
vim.opt.foldenable = true

-- Set folding method to expression
vim.opt.foldmethod = "expr"

-- Use Treesitter as the primary folding expression
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"

vim.opt.foldcolumn = "0"

vim.o.foldtext = ""

vim.opt.fillchars:append({ fold = " " })

-- Set the initial fold level (high number means folds are open by default)
vim.opt.foldlevelstart = 99

-- Save undo history to disk.
vim.opt.undofile = true

-- Make searches case-insensitive by default.
vim.opt.ignorecase = true

-- Make searches case-sensitive when uppercase is used.
vim.opt.smartcase = true

-- Always show the sign column.
vim.opt.signcolumn = "yes"

-- Set delay for CursorHold and related events.
vim.opt.updatetime = 150

-- Set timeout for mapped key sequences.
vim.opt.timeoutlen = 300

-- Open vertical splits to the right.
vim.opt.splitright = true

-- Open horizontal splits below.
vim.opt.splitbelow = true

-- Use one statusline at the bottom of Neovim instead of one per split.
vim.opt.laststatus = 3

-- Draw visible borders between horizontally and vertically split windows.
vim.opt.fillchars:append({
	horiz = "─",
	horizup = "┴",
	horizdown = "┬",
	vert = "│",
	vertleft = "┤",
	vertright = "├",
	verthoriz = "┼",
})

-- Highlight the current line.
vim.opt.cursorline = true

-- Highlight matching brackets
vim.opt.showmatch = true

-- Keep context lines above and below the cursor.
vim.opt.scrolloff = 8

-- Enable 24-bit terminal colors.
vim.opt.termguicolors = true

-- Disable visual line wrapping.
vim.opt.wrap = false

-- Preview substitution commands live.
vim.opt.inccommand = "split"

-- Ask for confirmation before abandoning unsaved changes.
vim.opt.confirm = true

-- Show a vertical guide column.
vim.opt.colorcolumn = "80"

-- Display tab characters as four spaces.
vim.opt.tabstop = 4

-- Use four spaces for indentation commands.
vim.opt.shiftwidth = 4

-- Use four spaces when pressing Tab.
vim.opt.softtabstop = 4

-- Convert typed tabs into spaces.
vim.opt.expandtab = true

-- Enable basic automatic indentation.
vim.opt.smartindent = true

-- Show invisible whitespace characters.
vim.opt.list = false
