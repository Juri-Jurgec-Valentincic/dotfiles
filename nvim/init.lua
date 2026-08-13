require("config.lazy")
require("set")

require("conform").formatters.djlint = {
	prepend_args = { "--indent", "2", "--format-css", "--format-js", "--indent-js", "2", "--profile", "'jinja'" },
}

require("lint").linters.djlint.args = {
	args = {
		"--profile",
		'"jinja"',
		"--linter-output-format",
		"{line}:{code}: {message}",
		"-",
	},
}

require("Comment.ft").jinja = "<!--%s-->"

local function delete_old_sessions()
	local max_days = 30
	local max_age = max_days * 24 * 60 * 60
	local now = os.time()
	local session_dir = vim.fn.stdpath("data") .. "/sessions"

	local sessions = {}
	for _, file in ipairs(vim.fn.readdir(session_dir)) do
		local path = session_dir .. "/" .. file
		local stat = vim.uv.fs_stat(path)

		if stat and stat.type == "file" then
			table.insert(sessions, {
				path = path,
				mtime = stat.mtime.sec,
			})
		end
	end

	-- Don't do anything if there are no sessions
	if #sessions == 0 then
		return
	end

	-- Sort newest → oldest
	table.sort(sessions, function(a, b)
		return a.mtime > b.mtime
	end)

	-- Delete sessions older than 30 days,
	-- but always keep the newest session.
	for i = 2, #sessions do
		local age = now - sessions[i].mtime

		if age > max_age then
			vim.fn.delete(sessions[i].path)
		end
	end
end

vim.api.nvim_create_autocmd("VimEnter", { callback = delete_old_sessions })
