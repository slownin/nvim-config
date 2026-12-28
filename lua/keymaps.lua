-- ウィンドウ間移動
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "左のウィンドウに移動" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "下のウィンドウに移動" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "上のウィンドウに移動" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "右のウィンドウに移動" })

-- ウィンドウ分割
vim.keymap.set("n", "<Leader>s", "<Cmd>sp<CR>", { desc = "ウィンドウを水平に分割" })
vim.keymap.set("n", "<Leader>v", "<Cmd>vs<CR>", { desc = "ウィンドウを垂直に分割" })

-- バッファ
vim.keymap.set("n", "<Leader>bd", "<Cmd>bdelete<CR>",   { desc = "バッファを削除" })
vim.keymap.set("n", "<leader>bD", "<Cmd>bdelete!<CR>", { desc = "バッファを削除（強制）" })
vim.keymap.set("n", "<leader>ba", function()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_valid(buf)
      and vim.bo[buf].buftype == ""
      and not vim.bo[buf].modified
    then
      vim.api.nvim_buf_delete(buf, { force = false })
    end
  end
end, { desc = "バッファを全て削除（未保存は飛ばす）" })

-- Neotree
vim.keymap.set("n", "<Leader>b", "<Cmd>Neotree toggle=true<CR>", { desc = "Neotree: 開く/閉じる" })

-- Telescope
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<Leader>ff", builtin.find_files, { desc = "Telescope: find files" })
vim.keymap.set("n", "<Leader>fg", builtin.live_grep,  { desc = "Telescope: live grep" })
vim.keymap.set("n", "<Leader>fb", builtin.buffers,    { desc = "Telescope: buffers" })
vim.keymap.set("n", "<Leader>fh", builtin.help_tags,  { desc = "Telescope: help tags" })

-- LazyGit
vim.keymap.set("n", "<Leader>gg", "<Cmd>LazyGit<CR>", { desc = "LazyGit: 起動" })

-- ToggleTerm
vim.keymap.set("n", "<C-t>", "<Cmd>ToggleTerm<CR>", { desc = "ターミナルを開く/閉じる" })
