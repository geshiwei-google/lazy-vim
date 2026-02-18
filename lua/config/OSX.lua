return {
  "ojroques/nvim-osc52",
  config = function()
    require("osc52").setup({
      max_length = 0,
      silent = false,
      trim = false,
      tmux_passthrough = true, -- MUST be true if you are in tmux
    })

    -- 1. Define a function that uses the plugin to copy
    local function copy(lines, _)
      require("osc52").copy(table.concat(lines, "\n"))
    end

    -- 2. Define a "fake" paste function (paste from remote to remote)
    -- (We can't paste FROM local TO remote via OSC52, so we just return the internal register)
    local function paste()
      return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") }
    end

    -- 3. FORCE Neovim to use these functions as the system clipboard
    vim.g.clipboard = {
      name = 'osc52',
      copy = {
        ['+'] = copy,
        ['*'] = copy,
      },
      paste = {
        ['+'] = paste,
        ['*'] = paste,
      },
    }

    -- 4. Sync standard yanking to this new "system clipboard"
    vim.opt.clipboard = "unnamedplus"
  end,
}
