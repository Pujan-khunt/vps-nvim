return {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = {
        "nvim-lua/plenary.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    keys = {
	    {
		    "<leader>fd",
		    function()
			    require("telescope.builtin").find_files()
		    end,
		    desc = "Find files in cwd"
	    },
      {
        "<leader>fr",
        function()
          require("telescope.builtin").resume()
        end,
        desc = "Resume to previously opened picker"
      }
    },
    opts = {
	    defaults = {
		    file_ignore_patterns = {".git/"},
	mappings = {
		i = {
			["<C-j>"] = "move_selection_next",
			["<C-k>"] = "move_selection_previous",
			["<C-v>"] = "file_vsplit",
			["<C-h>"] = "file_split",
			["<C-l>"] = "select_default",
			["<C-o>"] = "close",
		},
	},
}

    }
}
