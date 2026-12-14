require("render-markdown").setup({
  file_types = { 'markdown', 'vimwiki' },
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
  anti_conceal = { enabled = true }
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
