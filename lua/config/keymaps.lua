local function diagnostic_jump(direction, severity)
	return function()
		vim.diagnostic.jump({
			count = direction * vim.v.count1,
			severity = severity,
		})
	end
end

local severity = vim.diagnostic.severity

vim.keymap.set("n", "]d", diagnostic_jump(1), {
	desc = "Next Diagnostic",
})

vim.keymap.set("n", "[d", diagnostic_jump(-1), {
	desc = "Previous Diagnostic",
})

vim.keymap.set("n", "]e", diagnostic_jump(1, severity.ERROR), {
	desc = "Next Error",
})

vim.keymap.set("n", "[e", diagnostic_jump(-1, severity.ERROR), {
	desc = "Previous Error",
})

vim.keymap.set("n", "]w", diagnostic_jump(1, severity.WARN), {
	desc = "Next Warning",
})

vim.keymap.set("n", "[w", diagnostic_jump(-1, severity.WARN), {
	desc = "Previous Warning",
})

-- `gc` is both the comment operator and the start of `gcc`/`gco`/`gcO`, so nvim waits `timeoutlen` after `gc`.
-- Past that it runs `gc` as an operator (O-PENDING), where `c` is no motion and cancels it.
-- Let that `c` finish the line comment, so `gcc` works however long the pause.
vim.keymap.set("o", "c", function()
	if vim.v.operator == "g@" and vim.o.operatorfunc == "v:lua.require'vim._comment'.operator" then
		return "_"
	end
	return "c"
end, { expr = true, desc = "Comment line (gcc after timeout)" })
