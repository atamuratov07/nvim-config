local M = {}

local compiler = "g++-15"
local terminal_width = 60

local compile_flags = {
	"-std=c++17",
	"-O2",
	"-Wall",
	"-Wextra",
	"-Wshadow",
	"-fdiagnostics-color=never",
}

local output_window

local function get_context()
	if vim.bo.filetype ~= "cpp" then
		vim.notify("Current file is not a C++ file", vim.log.levels.ERROR)
		return
	end

	local source = vim.api.nvim_buf_get_name(0)

	if source == "" then
		vim.notify("Save the file before compiling", vim.log.levels.ERROR)
		return
	end

	vim.cmd.write()

	local directory = vim.fn.fnamemodify(source, ":h")
	local filename = vim.fn.fnamemodify(source, ":t:r")

	local binary_directory = vim.fn.stdpath("cache") .. "/cpp"
	vim.fn.mkdir(binary_directory, "p")

	local binary = binary_directory .. "/" .. filename

	return {
		source = source,
		directory = directory,
		binary = binary,
		input = directory .. "/input.txt",
	}
end

local function set_compiler_errors(output)
	local lines = vim.split(output or "", "\n", {
		plain = true,
		trimempty = true,
	})

	vim.fn.setqflist({}, " ", {
		title = "C++ compiler",
		lines = lines,
		efm = vim.o.errorformat,
	})
end

local function close_output_window()
	if output_window and vim.api.nvim_win_is_valid(output_window) then
		vim.api.nvim_win_close(output_window, true)
	end

	output_window = nil
end

local function open_output_terminal(context, use_input_file)
	if use_input_file and vim.fn.filereadable(context.input) ~= 1 then
		vim.notify("Input file not found: " .. context.input, vim.log.levels.ERROR)
		return
	end

	close_output_window()

	vim.cmd("botright " .. terminal_width .. "vsplit")
	vim.cmd.enew()

	output_window = vim.api.nvim_get_current_win()
	local buffer = vim.api.nvim_get_current_buf()

	vim.bo[buffer].bufhidden = "wipe"
	vim.bo[buffer].swapfile = false

	vim.wo[output_window].winfixwidth = true
	vim.wo[output_window].winbar = use_input_file and " C++ Output — input.txt " or " C++ Output — interactive "

	local command

	if use_input_file then
		command = {
			vim.o.shell,
			vim.o.shellcmdflag,
			vim.fn.shellescape(context.binary) .. " < " .. vim.fn.shellescape(context.input),
		}
	else
		command = { context.binary }
	end

	local job = vim.fn.jobstart(command, {
		term = true,
		cwd = context.directory,
	})

	if job <= 0 then
		close_output_window()
		vim.notify("Failed to start the executable", vim.log.levels.ERROR)
		return
	end

	vim.cmd.startinsert()
end

local function compile(run_mode)
	local context = get_context()

	if not context then
		return
	end

	if vim.fn.executable(compiler) ~= 1 then
		vim.notify(compiler .. " was not found in PATH", vim.log.levels.ERROR)
		return
	end

	local command = { compiler }

	vim.list_extend(command, compile_flags)
	vim.list_extend(command, {
		context.source,
		"-o",
		context.binary,
	})

	vim.notify("Compiling…")

	vim.system(command, {
		cwd = context.directory,
		text = true,
	}, function(result)
		vim.schedule(function()
			local output = table.concat({
				result.stdout or "",
				result.stderr or "",
			}, "\n")

			set_compiler_errors(output)

			if result.code ~= 0 then
				vim.cmd.copen()
				vim.notify("Compilation failed", vim.log.levels.ERROR)
				return
			end

			vim.cmd.cclose()

			if run_mode == "interactive" then
				open_output_terminal(context, false)
			elseif run_mode == "input" then
				open_output_terminal(context, true)
			else
				vim.notify("Compilation successful")
			end
		end)
	end)
end

function M.compile()
	compile(nil)
end

function M.run()
	compile("interactive")
end

function M.run_input()
	compile("input")
end

function M.insert_template()
	local buffer = vim.api.nvim_get_current_buf()
	local lines = vim.api.nvim_buf_get_lines(buffer, 0, -1, false)

	local is_empty = #lines == 1 and lines[1] == ""

	if not is_empty then
		vim.notify("Current buffer is not empty", vim.log.levels.ERROR)
		return
	end

	local template = vim.fn.stdpath("config") .. "/templates/cp_template.cpp"

	if vim.fn.filereadable(template) ~= 1 then
		vim.notify("C++ template not found: " .. template, vim.log.levels.ERROR)
		return
	end

	local template_lines = vim.fn.readfile(template)

	vim.api.nvim_buf_set_lines(buffer, 0, -1, false, template_lines)

	vim.bo[buffer].filetype = "cpp"
	vim.cmd.normal({ args = { "gg" }, bang = true })
end

vim.api.nvim_create_user_command("CppCompile", M.compile, {
	desc = "Compile the current C++ file",
})

vim.api.nvim_create_user_command("CppRun", M.run, {
	desc = "Compile and run C++ interactively",
})

vim.api.nvim_create_user_command("CppRunInput", M.run_input, {
	desc = "Compile and run C++ using input.txt",
})

vim.api.nvim_create_user_command("CppTemplate", M.insert_template, {
	desc = "Insert the competitive-programming C++ template",
})

local group = vim.api.nvim_create_augroup("damir_cpp", {
	clear = true,
})

vim.api.nvim_create_autocmd("FileType", {
	group = group,
	pattern = "cpp",
	callback = function(event)
		vim.keymap.set("n", "<leader>cc", M.compile, {
			buffer = event.buf,
			desc = "Compile C++",
		})

		vim.keymap.set("n", "<leader>cr", M.run, {
			buffer = event.buf,
			desc = "Compile and run C++ interactively",
		})

		vim.keymap.set("n", "<leader>ci", M.run_input, {
			buffer = event.buf,
			desc = "Compile and run C++ with input.txt",
		})
	end,
})

return M
