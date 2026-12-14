local vue_project = require('vue_project')

vim.lsp.config('vue_ls', {
  cmd = { 'vue-language-server', '--stdio' },
  filetypes = { 'vue' },
  init_options = { vue = { hybridMode = true } }
})

-- vue_ls forwards <script> requests to a tsserver-based client running @vue/typescript-plugin.
-- tsc (TypeScript 7 native) doesn't support plugins, so vtsls replaces it in Vue projects.
vim.lsp.config('vtsls', {
  filetypes = { 'vue', 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
  root_dir = function(bufnr, on_dir)
    local root = vue_project(bufnr)
    if root then on_dir(root) end
  end,
  settings = {
    vtsls = {
      tsserver = {
        globalPlugins = {
          {
            name = '@vue/typescript-plugin',
            location = vim.fn.stdpath('data') .. '/mason/packages/vue-language-server/node_modules/@vue/language-server',
            languages = { 'vue' },
            configNamespace = 'typescript',
          },
        },
      },
    },
  },
})

vim.lsp.enable({ 'vue_ls', 'vtsls' })
