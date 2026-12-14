-- custom `Yank` command

vim.api.nvim_create_user_command('Yank', function(opts)

  -- get the whole buffer or selected lines
  local lines = vim.api.nvim_buf_get_lines(0, opts.line1 - 1, opts.line2, false)

  -- copy it to the computer clipboard via OSC 52
  require('vim.ui.clipboard.osc52').copy('+')(lines)

  -- confirm the escape sequence was sent
  -- OSC 52 writes get no terminal acknowledgement so we can't confirm success
  vim.notify(('%d line%s copied'):format(#lines, #lines == 1 and '' or 's'))

end, { range = '%', desc = 'Copy buffer or range to the clipboard' })
