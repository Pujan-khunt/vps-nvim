local map = vim.keymap.set

map("n", "<leader>q", "<cmd>q<cr>", { desc = "Close Window" })
map("n", "<C-q>", "<cmd>qa!<cr>", { desc = "Quit Neovim" })

map("n", "<leader>v", "<cmd>vsplit<cr>", { desc = "Create a vertical split" })
map("n", "<leader>h", "<cmd>split<cr>", { desc = "Create a horizontal split" })

map("v", "<leader>y", "\"+y", { desc = "Copy visual into system clipboard" })
