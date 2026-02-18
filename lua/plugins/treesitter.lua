return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, {
          "bash",
          "c",
          "cpp",
          "go",
          "java",
          "javascript",
          "json",
          "lua",
          "markdown",
          "markdown_inline",
          "proto",
          "python",
          "query",
          "regex",
          "tsx",
          "typescript",
          "vim",
          "yaml",
        })
      end
    end,
  },
}
