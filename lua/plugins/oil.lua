return {
  "stevearc/oil.nvim",
  dependencies = { { "nvim-mini/mini.icons", opts = {} } },
  -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
  lazy = false,
  keys = {
	  {
		  "<leader>e",
		  "<cmd>Oil<cr>",
		  desc = "Open Oil Buffer"
	  },
  },
  opts = {
	  delete_to_trash = true,
	keymaps = {
		["l"] = { "actions.select", mode = "n" },
		["h"] = { "actions.parent", mode = "n" },
	},
  },
}
