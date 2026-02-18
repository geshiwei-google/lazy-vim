-- ~/.config/nvim/lua/config/glug_setup.lua
-- Handles setup for Google-internal plugins managed by Glug.

local function setup_glug_plugins()
  local google_vim = "/usr/share/vim/google/google.vim"
  if vim.fn.filereadable(google_vim) == 1 then
    vim.cmd("source " .. google_vim)

    -- Load Google plugins using Glug
    vim.cmd("Glug critique")
    vim.cmd("Glug piper")
    vim.cmd("Glug blaze")
    vim.cmd("Glug codefmt")
    vim.cmd("Glug codefmt-google")
    vim.cmd("Glug relatedfiles plugin[mappings]")

    -- Setup FormatCode mapping
    vim.keymap.set({ "n", "v" }, "<leader>cf", function()
      vim.cmd("FormatCode")
    end, { desc = "Format Code (Glug)" })
  else
    vim.notify("WARNING: Google Vim config not found at " .. google_vim, vim.log.levels.WARN)
  end
end

setup_glug_plugins()

