-- Returns the root of the buffer's nearest package.json if that package depends on Vue, otherwise nil
return function(bufnr)
  local root = vim.fs.root(bufnr, 'package.json')
  if not root then return nil end
  local ok, pkg = pcall(vim.json.decode, table.concat(vim.fn.readfile(root .. '/package.json'), '\n'))
  if not ok or type(pkg) ~= 'table' then return nil end
  local deps = vim.tbl_extend('force', pkg.dependencies or {}, pkg.devDependencies or {})
  return deps.vue and root or nil
end
