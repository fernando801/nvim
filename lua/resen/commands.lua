vim.api.nvim_create_user_command("CopyRelativePath", function()
	local path = vim.fn.fnamemodify(vim.fn.expand("%:p"), ":.")
	vim.fn.setreg("+", path)
	vim.notify("Copied relative path: " .. path)
end, {
	desc = "Copy current file path relative to cwd",
})
