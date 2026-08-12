require("set")
require("config.lazy")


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
