local highlights = require('virdant.highlights')

local M = {}

function M.setup(opts)
  opts = opts or {}

  -- Filetype detection for .vir files
  vim.filetype.add({
    extension = { vir = 'virdant' },
  })

  -- LSP client registration for vir-ls
  vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('virdant-ls', { clear = true }),
    pattern = 'virdant',
    callback = function()
      local lspconfig = require('lspconfig')
      local configs = require('lspconfig.configs')

      if not configs['vir-ls'] then
        configs['vir-ls'] = {
          default_config = {
            cmd = opts.lsp_cmd or { 'vir-ls', 'serve' },
            filetypes = { 'virdant' },
            root_dir = lspconfig.util.root_pattern('.git', 'Virdant.toml'),
            name = 'vir-ls',
          },
        }
      end

      lspconfig['vir-ls'].setup({})
    end,
  })

  -- Tree-sitter: register the language name.
  -- Neovim will find parser/virdant.so on the runtimepath
  -- (e.g. ~/.config/nvim/parser/virdant.so, or a plugin's parser/ dir)
  -- automatically. No need for manual loading.
  vim.treesitter.language.register('virdant', 'virdant')

  -- Apply Virdant-specific highlight colors
  highlights.setup(opts)
end

return M
