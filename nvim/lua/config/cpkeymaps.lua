-- Insert Codeforces Template
vim.keymap.set("n", "<leader>tmpcf", function()
	local template = {
		"#include <bits/stdc++.h>",
		"#define int long long",
		"#define endl '\\n'",
		"using namespace std;",
		"void solve(){",
		"    ",
		"}",
		"signed main() {",
		"    ios::sync_with_stdio(false);",
		"    cin.tie(nullptr);",
		"    int t;cin>>t;",
		"    while(t--){",
		"        solve();",
		"    }",
		"    return 0;",
		"}",
	}
	vim.api.nvim_buf_set_lines(0, 0, -1, false, template)
	vim.api.nvim_win_set_cursor(0, { 6, 4 })
	vim.cmd("startinsert!")
end, { noremap = true, silent = true, desc = "Insert Codeforces template" })

-- Insert CSES Template
vim.keymap.set("n", "<leader>tmpcs", function()
	local template = {
		"#include <bits/stdc++.h>",
		"#define int long long",
		"#define endl '\\n'",
		"using namespace std;",
		"void solve(){",
		"    ",
		"}",
		"signed main() {",
		"    ios::sync_with_stdio(false);",
		"    cin.tie(nullptr);",
		"    solve();",
		"    return 0;",
		"}",
	}
	vim.api.nvim_buf_set_lines(0, 0, -1, false, template)
	vim.api.nvim_win_set_cursor(0, { 6, 4 })
	vim.cmd("startinsert!")
end, { noremap = true, silent = true, desc = "Insert CSES template" })

-- Stage Current File In ~/cses For Easy CSES Upload
vim.keymap.set("n", "<leader>cses", function()
	vim.cmd("write")
	local src = vim.fn.expand("%:p")
	local name = vim.fn.expand("%:t")
	local dir = vim.fn.expand("~/cses")
	vim.fn.mkdir(dir, "p")
	-- clear out the previously staged file so only one is ever there
	for _, f in ipairs(vim.fn.glob(dir .. "/*", false, true)) do
		vim.fn.delete(f)
	end
	local dst = dir .. "/" .. name
	vim.fn.writefile(vim.fn.readfile(src, "b"), dst, "b")
	vim.fn.setreg("+", dst)
	local id = name:match("(%d+)%.%w+$")
	vim.notify("Ready: " .. name .. (id and ("  (task " .. id .. ")") or ""))
end, { noremap = true, silent = true, desc = "Stage current file for CSES upload" })
