return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      {
        "vintharas/telescope-codesearch.nvim",
        url = "sso://user/vintharas/telescope-codesearch.nvim",
        config = function()
          require("telescope").load_extension("codesearch")
        end,
        keys = {
          { "<leader>sc", "<cmd>Telescope codesearch find_query<cr>", desc = "CodeSearch" },
          { "<leader>sf", "<cmd>Telescope codesearch find_files<cr>", desc = "CS Files" },
        },
      },
    },
    opts = function(_, opts)
      local actions = require("telescope.actions")
      opts.defaults = vim.tbl_deep_extend("force", opts.defaults or {}, {
        layout_strategy = "horizontal",
        layout_config = { prompt_position = "top" },
        sorting_strategy = "ascending",
        mappings = {
          i = {
            ["<C-j>"] = actions.move_selection_next,
            ["<C-k>"] = actions.move_selection_previous,
            ["<C-c>"] = actions.close,
            ["<C-h>"] = actions.preview_scrolling_left,
            ["<C-l>"] = actions.preview_scrolling_right,
          },
          n = {
            ["q"] = actions.close,
            ["<C-c>"] = actions.close,
          },
        },
      })
    end,
  },
  {
    "vintharas/goog-terms.nvim",
    url = "sso://user/vintharas/goog-terms.nvim",
    opts = {},
  },
  {
    "aktau/telescope-citc.nvim",
    url = "sso://googler@user/aktau/telescope-citc.nvim",
    dependencies = { "nvim-telescope/telescope.nvim" },
    config = function()
      require("telescope").load_extension("citc")
    end,
    keys = {
      { "<leader>ci", "<cmd>Telescope citc workspaces<cr>", desc = "CitC Clients" },
    },
  },
}

