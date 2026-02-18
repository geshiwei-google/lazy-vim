return {
  {
    "LazyVim/LazyVim",
    opts = {
      format = {
        timeout_ms = 10000, -- Google3 formatting can be slow
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters = opts.formatters or {}
      opts.formatters.codefmt = {
        command = "FormatCode",
        condition = function()
          return vim.fn.exists(":FormatCode") == 2
        end,
      }
      -- Note: codefmt is a Vim command, so conform might need a bit of a wrapper 
      -- or we can just use an autocmd as a fallback.
      -- However, for Google3, it's often better to just rely on CiderLSP formatting if available,
      -- or call the vim command directly.
    end,
  },
}
