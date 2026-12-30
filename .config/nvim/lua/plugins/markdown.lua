require("render-markdown").setup({
  file_types = { 'markdown', 'vimwiki' },
  render_modes = { 'n', 'c', 't', 'i' },  -- the default modes, plus INSERT
  heading = {
    enabled = false
    --sign = false,
    --width = 'block',
    --position = 'inline'
  },
  pipe_table = {
    border_enabled = true,
    style = 'none'
  },
  bullet = { enabled = false },
  -- cursor line: rendered in NORMAL (and while typing a command), raw in INSERT
  anti_conceal = { enabled = true, disabled_modes = { 'n', 'c' } },
  win_options = { concealcursor = { rendered = 'nc' } },
  code = {
    conceal_delimiters = false,
    sign = false,
    style='full',
    width='block',
    border='thick',
    disable_background = true,
    highlight_border = false
  }
})

-- toggle rendering (and concealment) with <C-s> in NORMAL and INSERT
-- (in these buffers, this replaces the default INSERT <C-s>, LSP signature help)
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('markdown_toggle', { clear = true }),
  pattern = { 'markdown', 'vimwiki' },
  callback = function(ev)
    vim.keymap.set({ 'n', 'i' }, '<C-s>', function()
      require('render-markdown').buf_toggle()
    end, { buffer = ev.buf, desc = 'Toggle Markdown rendering' })
  end,
})
