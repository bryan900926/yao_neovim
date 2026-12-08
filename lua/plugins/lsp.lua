return {
    "neovim/nvim-lspconfig",
    config = function()
      -- Connect LSP to the autocomplete engine
      local capabilities = require('cmp_nvim_lsp').default_capabilities()
      
      vim.lsp.config.clangd = {
          capabilities = capabilities,
      }
      vim.lsp.config.pyright = {
          capabilities = capabilities,
      }

      vim.lsp.enable({ "clangd", "pyright" })
    end
  }
 
