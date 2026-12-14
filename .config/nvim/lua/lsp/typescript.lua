local vue_project = require('vue_project')

-- Vue projects use vtsls instead (see lsp/vue.lua)
vim.lsp.config('tsc', {
  cmd = { 'tsc', '--lsp', '--stdio' },
  filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
  root_dir = function(bufnr, on_dir)
    if vue_project(bufnr) then return end
    on_dir(vim.fs.root(bufnr, { 'tsconfig.json', 'jsconfig.json', 'package.json', '.git' }))
  end,
})

vim.lsp.enable('tsc')
