-- Leader Key
vim.g.mapleader = "æ"

-- Clipboard & Selection
vim.api.nvim_set_keymap("v", "<leader>y", '"+y', { noremap = true, silent = true })
vim.api.nvim_set_keymap("v", "<leader>q", '"+d', { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>Y", ":%y+<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>V", "ggVG", { noremap = true, silent = true })

-- Window Resize
vim.keymap.set("n", "<C-j>", function()
	vim.cmd("resize +5")
end, { noremap = true, silent = true })
vim.keymap.set("n", "<C-k>", function()
	vim.cmd("resize -5")
end, { noremap = true, silent = true })
vim.keymap.set("n", "<C-h>", function()
	vim.cmd("vertical resize +5")
end, { noremap = true, silent = true })
vim.keymap.set("n", "<C-l>", function()
	vim.cmd("vertical resize -5")
end, { noremap = true, silent = true })

-- Window Navigation
vim.api.nvim_set_keymap("n", "<leader>h", "<C-w>h", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>j", "<C-w>j", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>k", "<C-w>k", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>l", "<C-w>l", { noremap = true, silent = true })

-- Motion Tweaks
vim.api.nvim_set_keymap("n", "t", "g_", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "e", "^", { noremap = true, silent = true })
vim.api.nvim_set_keymap("v", "t", "g_", { noremap = true, silent = true })
vim.api.nvim_set_keymap("v", "e", "^", { noremap = true, silent = true })

-- Auto-Indent
vim.keymap.set("i", "<C-F>", "<C-O>==", { noremap = true, silent = true })
vim.keymap.set("n", "<C-F>", "==", { noremap = true, silent = true })
vim.keymap.set("v", "<C-F>", "=gv", { noremap = true, silent = true })

-- Move Lines Visually
vim.keymap.set("v", ">", ">gv")
vim.keymap.set("v", "<", "<gv")

-- Disable `K` (Doc lookup)
vim.keymap.set({ "n", "v" }, "K", "<nop>")

-- Dot is NOP
vim.keymap.set("n", ".", "<Nop>", { noremap = true })

-- Show And Copy Current File Path | Current File Path With Filename
vim.api.nvim_set_keymap(
	"n",
	"<leader>½",
	[[:let @+ = expand('%:p:h') | echo expand('%:p:h')<CR>]],
	{ noremap = true, silent = true }
)
vim.api.nvim_set_keymap(
	"n",
	"<leader>§",
	[[:let @+ = expand('%:p') | echo expand('%:p')<CR>]],
	{ noremap = true, silent = true }
)

-- Clear Search Highlight
vim.api.nvim_set_keymap("n", "<leader>9", ":nohlsearch<CR>", { noremap = true, silent = true })

-- Prevent Auto-Commenting New Lines
vim.api.nvim_create_autocmd("BufEnter", {
	callback = function()
		vim.opt.formatoptions:remove({ "o", "r" })
	end,
})

-- Move line up/down with Alt + Up/Down (Normal, Insert, Visual modes)
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { noremap = true, silent = true })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { noremap = true, silent = true })
vim.keymap.set("i", "<A-j>", "<Esc>:m .+1<CR>==gi", { noremap = true, silent = true })
vim.keymap.set("i", "<A-k>", "<Esc>:m .-2<CR>==gi", { noremap = true, silent = true })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { noremap = true, silent = true })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { noremap = true, silent = true })

-- Insert blank line above and below the current line (Normal, Insert modes)
vim.keymap.set("n", "<M-h>", "O<Esc>", { noremap = true, silent = true })
vim.keymap.set("n", "<M-l>", "o<Esc>", { noremap = true, silent = true })
vim.keymap.set("i", "<M-h>", "<Esc>O", { noremap = true, silent = true })
vim.keymap.set("i", "<M-l>", "<Esc>o", { noremap = true, silent = true })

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
