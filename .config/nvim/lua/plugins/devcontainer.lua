require('devcontainer-cli').setup({
  interactive = false,
  toplevel = true,
  remove_existing_container = true,
  dotfiles_repository = nil,   -- see note below — the README's default points at the author's own dotfiles
  shell = 'bash',
  nvim_binary = 'nvim',
  log_level = 'debug',
  console_level = 'info',
})
