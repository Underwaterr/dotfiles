require('options')

require('plugins')
require('plugins.dracula')      -- color scheme
require('plugins.gitsigns')     -- git integration for buffers
require('plugins.lualine')      -- status bar
require('plugins.mason')        -- package manager
require('plugins.nvim-tree')    -- file explorer
require('plugins.treesitter')   -- parsing!
require('plugins.markdown')     -- markdown
require('plugins.vimwiki')      -- wiki
--require('plugins.devcontainer') -- dev container

require('lsp.antlers')
require('lsp.astro')
require('lsp.bash')
require('lsp.jinja')
require('lsp.lua')
require('lsp.postgres')
require('lsp.pug')
require('lsp.python')
require('lsp.ruby')
require('lsp.terraform')
require('lsp.toml')
require('lsp.typescript')
require('lsp.vue')

require('diagnostics')
require('filetypes')

require('commands.trash')
require('commands.yank')
