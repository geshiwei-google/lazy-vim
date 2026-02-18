return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ciderlsp = {},
      },
      setup = {
        -- Exclusive LSP in Google3: skip all other servers if in a google3/citc workspace
        ["*"] = function(server, _)
          local util = require("lspconfig.util")
          local root_dir = util.root_pattern(".citc", "google3")(vim.fn.getcwd())
          if root_dir and server ~= "ciderlsp" then
            return true -- Skip this server
          end
        end,
        ciderlsp = function(_, opts)
          local lspconfig = require("lspconfig")
          local configs = require("lspconfig.configs")

          if not configs.ciderlsp then
            local ciderlsp_settings = {
              "enable_placeholders",
              "enable:inlay_hints_kotlin_show_local_variable_types",
            }
            configs.ciderlsp = {
              default_config = {
                cmd = {
                  "/google/bin/releases/cider/ciderlsp/ciderlsp",
                  "--tooltag=nvim-lspconfig",
                  "--noforward_sync_responses",
                  "--request_options=" .. table.concat(ciderlsp_settings, ","),
                },
                filetypes = {
                  "borg",
                  "bzl",
                  "c",
                  "cpp",
                  "gcl",
                  "go",
                  "java",
                  "javascript",
                  "kotlin",
                  "objc",
                  "proto",
                  "python",
                  "textpb",
                  "textproto",
                  "typescript",
                },
                offset_encoding = "utf-8",
                root_dir = lspconfig.util.root_pattern(".citc", "google3"),
                settings = {},
              },
            }
          end
        end,
      },
    },
    init = function()
      -- Ensure keymaps are set when CiderLSP attaches
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if client and client.name == "ciderlsp" then
            local opts = { buffer = args.buf, silent = true }
            vim.keymap.set("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Go to Definition" }))
            vim.keymap.set("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "Find References" }))
            vim.keymap.set("n", "gi", vim.lsp.buf.implementation, vim.tbl_extend("force", opts, { desc = "Go to Implementation" }))
            vim.keymap.set("n", "gt", vim.lsp.buf.type_definition, vim.tbl_extend("force", opts, { desc = "Go to Type Definition" }))
          end
        end,
      })
    end,
  },
}

