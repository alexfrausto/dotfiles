vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true

vim.opt.termguicolors = true

-- [[ Setting options ]]
vim.o.number = true
vim.o.relativenumber = true

vim.o.mouse = 'a'

vim.o.showmode = false

vim.o.breakindent = true
vim.o.wrap = false

vim.o.undofile = true

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.signcolumn = 'yes'

vim.o.updatetime = 250

vim.o.timeoutlen = 300

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

vim.o.inccommand = 'split'

vim.o.cursorline = true

vim.o.scrolloff = 10

vim.o.confirm = true

vim.cmd [[set noswapfile]]

-- [[ Basic Keymaps ]]
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic Config & Keymaps
vim.diagnostic.config {
  update_in_insert = false,
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = vim.diagnostic.severity.ERROR },

  virtual_text = true, -- Text shows up at the end of the line
  virtual_lines = false, -- Teest shows up underneath the line, with virtual lines

  -- Auto open the float, so you can easily read the errors when jumping with `[d` and `]d`
  jump = { float = true },
}

vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv")
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv")
vim.keymap.set('n', '<C-u>', '<C-u>zz')
vim.keymap.set('n', '<C-d>', '<C-d>zz')
vim.keymap.set('n', 'n', 'nzzzv')
vim.keymap.set('n', 'N', 'Nzzzv')

vim.keymap.set({ 'n', 'x' }, 'gy', '"+y', { desc = 'Copy to system clipboard' })
vim.keymap.set({ 'n', 'x' }, 'gY', '"+Y', { desc = 'Copy line to system clipboard' })
vim.keymap.set('n', 'gp', '"+p', { desc = 'Paste from system clipboard' })
vim.keymap.set('x', 'gp', '"+P', { desc = 'Paste from system clipboard' })
vim.keymap.set({ 'n', 'v' }, '<leader>d', '"_d', { desc = 'Delete without yanking' })

vim.keymap.set('n', '<leader>S', ':%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>', { desc = 'Search and Replace current word' })

local function system_open()
  local path = vim.fn.expand '%:p'
  vim.fn.jobstart({ 'open', '-R', path }, { detach = true })
end
vim.keymap.set('n', '<leader>oF', system_open, { desc = '[O]pen in [F]inder' })

-- [[ Basic Autocommands ]]
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function() vim.hl.on_yank() end,
})

vim.pack.add {
  'https://github.com/Mofiqul/dracula.nvim',
  'https://github.com/LunarVim/bigfile.nvim',
  'https://github.com/NMAC427/guess-indent.nvim',
  'https://github.com/lewis6991/gitsigns.nvim',
  'https://github.com/folke/which-key.nvim',
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/nvim-telescope/telescope-ui-select.nvim',
  'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/folke/trouble.nvim',
  { src = 'https://github.com/neovim/nvim-lspconfig', name = 'lspconfig' },
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/WhoIsSethDaniel/mason-tool-installer',
  'https://github.com/j-hui/fidget.nvim',
  'https://github.com/stevearc/conform.nvim',
  'https://github.com/saghen/blink.cmp',
  'https://github.com/L3MON4D3/LuaSnip',
  'https://github.com/rafamadriz/friendly-snippets',
  'https://github.com/fang2hou/blink-copilot',
  'https://github.com/saghen/blink.compat',
  'https://github.com/folke/todo-comments.nvim',
  'https://github.com/nvim-mini/mini.nvim',
  'https://github.com/nvim-treesitter/nvim-treesitter',
  'https://github.com/nvim-treesitter/nvim-treesitter-textobjects',
  'https://github.com/zbirenbaum/copilot.lua',
  'https://github.com/mfussenegger/nvim-dap',
  'https://github.com/rcarriga/nvim-dap-ui',
  'https://github.com/nvim-neotest/nvim-nio',
  'https://github.com/jay-babu/mason-nvim-dap.nvim',
  'https://github.com/leoluz/nvim-dap-go',
  'https://github.com/mfussenegger/nvim-lint',
  'https://github.com/windwp/nvim-autopairs',
  'https://github.com/lukas-reineke/indent-blankline.nvim',
  'https://github.com/stevearc/oil.nvim',
  'https://github.com/catgoose/nvim-colorizer.lua',
  'https://github.com/windwp/nvim-ts-autotag',
  'https://github.com/ThePrimeagen/harpoon',
  'https://github.com/kristijanhusak/vim-dadbod-ui',
  'https://github.com/tpope/vim-dadbod',
  'https://github.com/kristijanhusak/vim-dadbod-completion',
  'https://github.com/mistweaverco/kulala.nvim',
  'https://github.com/kdheepak/lazygit.nvim',
  'https://github.com/adalessa/laravel.nvim',
  'https://github.com/nvim-flutter/flutter-tools.nvim',
  'https://github.com/obsidian-nvim/obsidian.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/folke/sidekick.nvim',
  'https://github.com/MeanderingProgrammer/render-markdown.nvim',
}

require('dracula').setup {
  italic_comment = true,
  transparent_bg = true,
}
vim.cmd.colorscheme 'dracula'
require('bigfile').setup()
require('guess-indent').setup()
require('gitsigns').setup {
  signs = {
    add = { text = '▎' },
    change = { text = '▎' },
    delete = { text = '' },
    topdelete = { text = '' },
    changedelete = { text = '▎' },
    untracked = { text = '▎' },
  },
  on_attach = function(bufnr)
    local gs = require 'gitsigns'
    local map = function(mode, keys, func, desc) vim.keymap.set(mode, keys, func, { buffer = bufnr, desc = 'Git: ' .. desc }) end

    map('n', ']h', function()
      if vim.wo.diff then
        vim.cmd.normal { ']c', bang = true }
      else
        gs.nav_hunk 'next'
      end
    end, 'Next Hunk')
    map('n', '[h', function()
      if vim.wo.diff then
        vim.cmd.normal { '[c', bang = true }
      else
        gs.nav_hunk 'prev'
      end
    end, 'Prev Hunk')

    map('n', '<leader>gs', gs.stage_hunk, 'Stage Hunk')
    map('v', '<leader>gs', function() gs.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'Stage Hunk')
    map('n', '<leader>gr', gs.reset_hunk, 'Reset Hunk')
    map('v', '<leader>gr', function() gs.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'Reset Hunk')
    map('n', '<leader>gS', gs.stage_buffer, 'Stage Buffer')
    map('n', '<leader>gp', gs.preview_hunk, 'Preview Hunk')
    map('n', '<leader>gb', function() gs.blame_line { full = false } end, 'Blame Line')
    map('n', '<leader>gB', function() gs.blame_line { full = true } end, 'Blame Line (full)')
    map('n', '<leader>gd', gs.diffthis, 'Diff This')
    map('n', '<leader>gD', function() gs.diffthis '~' end, 'Diff ~')
    map('n', '<leader>tb', gs.toggle_current_line_blame, 'Toggle Line Blame')
  end,
}
require('which-key').setup()
require('which-key').add {
  { '<leader>c', group = '[C]ode' },
  { '<leader>s', group = '[S]earch' },
  { '<leader>g', group = '[G]it' },
  { '<leader>l', group = '[L]aravel' },
  { '<leader>f', group = '[F]lutter' },
  { '<leader>d', group = '[D]atabase' },
  { '<leader>a', group = '[A]I' },
  { '<leader>R', group = '[R]equests' },
  { '<leader>o', group = '[O]pen' },
  { '<leader>t', group = '[T]oggle' },
  { '<leader>x', group = 'Trouble / [X] Diagnostics' },
  { '<leader>S', group = '[S]essions' },
  { '<leader>T', group = '[T]ests' },
}
require('telescope').setup {
  defaults = {
    sorting_strategy = 'ascending',
    layout_config = { horizontal = { prompt_position = 'top' } },
    mappings = { n = { ['q'] = require('telescope.actions').close } },
    file_ignore_patterns = {
      'node_modules',
      '.git/',
      '.cache/',
      'vendor/',
      'dist/',
      'build/',
      'target/',
      '.idea/',
      '.vscode/',
      '%.lock',
    },
  },
  pickers = {
    find_files = { hidden = true, follow = true, no_ignore = true },
    live_grep = {
      additional_args = function() return { '--color=never', '--no-heading', '--with-filename', '--line-number', '--column', '--smart-case' } end,
    },
  },
  extensions = {
    ['ui-select'] = {
      require('telescope.themes').get_dropdown {},
    },
  },
}

pcall(require('telescope').load_extension, 'fzf')
pcall(require('telescope').load_extension, 'ui-select')

local builtin = require 'telescope.builtin'
vim.keymap.set('n', '<leader><leader>', builtin.find_files, { desc = '[ ] Search existing buffers' })
vim.keymap.set('n', '<leader>sb', builtin.buffers, { desc = '[S]earch [B]uffers' })
vim.keymap.set('n', '<leader>/', builtin.live_grep, { desc = '[/] Search by Grep' })
vim.keymap.set('n', 'g/', builtin.current_buffer_fuzzy_find, { desc = 'Fuzzy search' })
vim.keymap.set('n', '<leader>?', builtin.oldfiles, { desc = '[?] Search recently opened files' })
vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('telescope-lsp-attach', { clear = true }),
  callback = function(event)
    local buf = event.buf
    vim.keymap.set('n', 'grr', builtin.lsp_references, { buffer = buf, desc = '[G]oto [R]eferences' })
    vim.keymap.set('n', 'gri', builtin.lsp_implementations, { buffer = buf, desc = '[G]oto [I]mplementation' })
    -- To jump back, press <C-t>.
    vim.keymap.set('n', 'grd', builtin.lsp_definitions, { buffer = buf, desc = '[G]oto [D]efinition' })
    vim.keymap.set('n', 'gO', builtin.lsp_document_symbols, { buffer = buf, desc = 'Open Document Symbols' })
    vim.keymap.set('n', 'gW', builtin.lsp_dynamic_workspace_symbols, { buffer = buf, desc = 'Open Workspace Symbols' })
    vim.keymap.set('n', 'grt', builtin.lsp_type_definitions, { buffer = buf, desc = '[G]oto [T]ype Definition' })
  end,
})

require('trouble').setup {}
vim.keymap.set('n', '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', { desc = 'Diagnostics (Trouble)' })
vim.keymap.set('n', '<leader>xd', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', { desc = 'Buffer Diagnostics (Trouble)' })
vim.keymap.set('n', '<leader>xq', '<cmd>Trouble qflist toggle<cr>', { desc = 'Quickfix List (Trouble)' })
vim.keymap.set('n', '<leader>xl', '<cmd>Trouble loclist toggle<cr>', { desc = 'Location List (Trouble)' })
vim.keymap.set('n', '<leader>xt', '<cmd>Trouble todo toggle<cr>', { desc = 'Todo Comments (Trouble)' })
require('mason').setup {}
require('fidget').setup {}

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
  callback = function(event)
    local map = function(keys, func, desc, mode)
      mode = mode or 'n'
      vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
    end

    map('grn', vim.lsp.buf.rename, '[R]e[n]ame')

    map('gra', vim.lsp.buf.code_action, '[G]oto Code [A]ction', { 'n', 'x' })

    map('grD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')

    -- When you move your cursor, the highlights will be cleared (the second autocommand).
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client:supports_method('textDocument/documentHighlight', event.buf) then
      local highlight_augroup = vim.api.nvim_create_augroup('lsp-highlight', { clear = false })
      vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.document_highlight,
      })

      vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.clear_references,
      })

      vim.api.nvim_create_autocmd('LspDetach', {
        group = vim.api.nvim_create_augroup('lsp-detach', { clear = true }),
        callback = function(event2)
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds { group = 'lsp-highlight', buffer = event2.buf }
        end,
      })
    end

    if client and client:supports_method('textDocument/inlayHint', event.buf) then
      map('<leader>th', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end, '[T]oggle Inlay [H]ints')
    end
  end,
})

-- NOTE: dart LSP is managed by flutter-tools.nvim — do not add 'dartls' here
local servers = {
  stylua = {},
  intelephense = {},
  gopls = {},
  html = {},
  tailwindcss = { filetypes_include = { 'blade', 'html' } },
  ts_ls = {},
  eslint = {},
  lua_ls = {
    on_init = function(client)
      if client.workspace_folders then
        local path = client.workspace_folders[1].name
        if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then return end
      end
      client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
        runtime = {
          version = 'LuaJIT',
          path = { 'lua/?.lua', 'lua/?/init.lua' },
        },
        workspace = {
          checkThirdParty = false,
          library = vim.tbl_extend('force', vim.api.nvim_get_runtime_file('', true), {
            '${3rd}/luv/library',
            '${3rd}/busted/library',
          }),
        },
      })
    end,
    settings = { Lua = {} },
  },
}
for name, server in pairs(servers) do
  vim.lsp.config(name, server)
  vim.lsp.enable(name)
end

local ensure_installed = {
  'intelephense',
  'gopls',
  'html-lsp',
  'tailwindcss-language-server',
  'typescript-language-server',
  'eslint-lsp',
  'gitleaks',
}
require('mason-tool-installer').setup { ensure_installed = ensure_installed }

require('conform').setup {
  notify_on_error = false,
  format_on_save = function(bufnr)
    local disable_filetypes = { c = true, cpp = true }
    if disable_filetypes[vim.bo[bufnr].filetype] then
      return nil
    else
      return {
        timeout_ms = 500,
        lsp_format = 'fallback',
      }
    end
  end,
  formatters_by_ft = {
    lua = { 'stylua' },
    php = { 'pint' },
    blade = { 'blade-formatter', 'pint', stop_after_first = true },
    javascript = { 'prettierd', 'prettier', stop_after_first = true },
    typescript = { 'prettierd', 'prettier', stop_after_first = true },
    css = { 'prettierd', 'prettier', stop_after_first = true },
    html = { 'prettierd', 'prettier', stop_after_first = true },
  },
}

vim.keymap.set('', '<leader>cf', function() require('conform').format { async = true, lsp_format = 'fallback' } end, { desc = '[C]ode [F]ormat buffer' })

require('blink-compat').setup {}
require('blink-copilot').setup {}
require('blink.cmp').setup {
  keymap = {
    preset = 'default',
  },
  appearance = {
    nerd_font_variant = 'mono',
  },
  completion = {
    documentation = { auto_show = true, auto_show_delay_ms = 300 },
  },
  sources = {
    default = { 'copilot', 'lsp', 'path', 'snippets' },
    per_filetype = {
      sql = { 'dadbod', 'copilot', 'lsp', 'path', 'snippets' },
    },
    providers = {
      copilot = {
        name = 'copilot',
        module = 'blink-copilot',
        score_offset = 100,
        async = true,
      },
      dadbod = { name = 'Dadbod', module = 'vim_dadbod_completion.blink' },
      laravel = {
        name = 'laravel',
        module = 'blink.compat.source',
        score_offset = 95,
      },
    },
  },
  fuzzy = { implementation = 'lua' },
  signature = { enabled = true },
}

require('luasnip').setup {}
require('luasnip.loaders.from_vscode').lazy_load()

require('todo-comments').setup { signs = false }

require('mini.ai').setup { n_lines = 500 }
require('mini.comment').setup()
require('mini.surround').setup()
require('mini.sessions').setup { autoread = true }
vim.keymap.set('n', '<leader>Ss', function()
  local name = vim.fn.input 'Session name: '
  if name ~= '' then require('mini.sessions').write(name) end
end, { desc = '[S]ession [S]ave' })
vim.keymap.set('n', '<leader>Sl', function() require('mini.sessions').select() end, { desc = '[S]ession [L]oad' })
vim.keymap.set('n', '<leader>Sd', function() require('mini.sessions').select 'delete' end, { desc = '[S]ession [D]elete' })
local statusline = require 'mini.statusline'
statusline.setup { use_icons = true }
---@diagnostic disable-next-line: duplicate-set-field
statusline.section_location = function() return '%2l:%-2v' end

vim.filetype.add {
  pattern = { ['.*%.blade%.php'] = 'blade' },
}
local parsers = {
  'bash',
  'c',
  'diff',
  'html',
  'lua',
  'luadoc',
  'markdown',
  'markdown_inline',
  'query',
  'vim',
  'vimdoc',
  'php',
  'blade',
  'css',
  'javascript',
  'typescript',
  'json',
  'yaml',
}
require('nvim-treesitter.install').install(parsers)
vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    local buf, filetype = args.buf, args.match
    local language = vim.treesitter.language.get_lang(filetype)
    if not language then return end
    if not vim.treesitter.language.add(language) then return end
    vim.treesitter.start(buf, language)
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

require('copilot').setup {
  suggestion = { enabled = false },
  panel = { enabled = false },
  filetypes = { markdown = true, help = true },
}

require('render-markdown').setup {
  file_types = { 'markdown' },
}

require('sidekick').setup {}
vim.keymap.set('n', '<tab>', function()
  if not require('sidekick').nes_jump_or_apply() then return '<Tab>' end
end, { desc = 'Goto/Apply Next Edit Suggestion', expr = true })
vim.keymap.set('n', '<leader>aa', function() require('sidekick.cli').toggle() end, { desc = 'Sidekick Toggle CLI' })
vim.keymap.set('x', '<leader>av', function() require('sidekick.cli').send { msg = '{selection}' } end, { desc = 'Send Visual Selection' })
vim.keymap.set('n', '<leader>af', function() require('sidekick.cli').send { msg = '{file}' } end, { desc = 'Send File' })
vim.keymap.set('n', '<leader>at', function() require('sidekick.cli').send { msg = '{this}' } end, { desc = 'Send This' })
vim.keymap.set('n', '<leader>ap', function() require('sidekick.cli').prompt() end, { desc = 'Sidekick Select Prompt' })

local dap = require 'dap'
local dapui = require 'dapui'

local vscode = require 'dap.ext.vscode'
local json = require 'plenary.json'
vscode.json_decode = function(str) return vim.json.decode(json.json_strip_comments(str)) end

require('mason-nvim-dap').setup {
  automatic_installation = true,
  handlers = {},
  ensure_installed = { 'php', 'delve' },
}

dapui.setup {}

vim.api.nvim_set_hl(0, 'DapBreak', { fg = '#e51400' })
vim.api.nvim_set_hl(0, 'DapStop', { fg = '#ffcc00' })
local breakpoint_icons = vim.g.have_nerd_font and { Breakpoint = '', BreakpointCondition = '', BreakpointRejected = '', LogPoint = '', Stopped = '' }
  or { Breakpoint = '●', BreakpointCondition = '⊜', BreakpointRejected = '⊘', LogPoint = '◆', Stopped = '⭔' }
for type, icon in pairs(breakpoint_icons) do
  local tp = 'Dap' .. type
  local hl = (type == 'Stopped') and 'DapStop' or 'DapBreak'
  vim.fn.sign_define(tp, { text = icon, texthl = hl, numhl = hl })
end

dap.listeners.after.event_initialized['dapui_config'] = dapui.open
dap.listeners.before.event_terminated['dapui_config'] = dapui.close
dap.listeners.before.event_exited['dapui_config'] = dapui.close

vim.keymap.set('n', '<F5>', function() dap.continue() end, { desc = 'Debug: Start/Continue' })
vim.keymap.set('n', '<F1>', function() dap.step_into() end, { desc = 'Debug: Step Into' })
vim.keymap.set('n', '<F2>', function() dap.step_over() end, { desc = 'Debug: Step Over' })
vim.keymap.set('n', '<F3>', function() dap.step_out() end, { desc = 'Debug: Step Out' })
vim.keymap.set('n', '<leader>b', function() dap.toggle_breakpoint() end, { desc = 'Debug: Toggle Breakpoint' })
vim.keymap.set('n', '<leader>B', function() dap.set_breakpoint(vim.fn.input 'Breakpoint condition: ') end, { desc = 'Debug: Set Breakpoint' })
vim.keymap.set('n', '<F7>', function() dapui.toggle() end, { desc = 'Debug: See last session result.' })
vim.keymap.set('n', '<leader>du', dapui.toggle, { desc = '[D]ebug [U]i' })

require('dap-go').setup {
  delve = { detached = vim.fn.has 'win32' == 0 },
}

local lint = require 'lint'
lint.linters_by_ft = {
  markdown = { 'markdownlint-cli2' },
  dockerfile = { 'hadolint' },
  php = { 'phpcs' },
  text = { 'vale' },
  ['*'] = { 'gitleaks' },
}
vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
  group = vim.api.nvim_create_augroup('lint', { clear = true }),
  callback = function()
    if vim.bo.modifiable then lint.try_lint() end
  end,
})

require('nvim-autopairs').setup {}

require('ibl').setup {}

local detail = false
require('oil').setup {
  default_file_explorer = true,
  delete_to_trash = true,
  keymaps = {
    ['gd'] = {
      desc = 'Toggle file detail view',
      callback = function()
        detail = not detail
        if detail then
          require('oil').set_columns { 'permissions', 'size', 'mtime' }
        else
          require('oil').set_columns {}
        end
      end,
    },
  },
}
vim.keymap.set('n', '<leader>.', function() require('oil').open(nil, { preview = { split = 'belowright' } }) end, { desc = 'File explorer' })

require('colorizer').setup {
  user_default_options = {
    mode = 'virtualtext',
    tailwind = 'both',
    tailwind_opts = { update_names = true },
    hsl_fn = true,
  },
}

require('nvim-ts-autotag').setup {
  opts = {
    enable_close = true,
    enable_rename = true,
    enable_close_on_slash = true,
  },
}

require('harpoon').setup()
vim.keymap.set('n', '<leader>h', require('harpoon.mark').add_file, { desc = '[H]arpoon file' })
vim.keymap.set('n', '<C-e>', require('harpoon.ui').toggle_quick_menu, { desc = 'Harpoon Menu' })
vim.keymap.set('n', '<C-1>', function() require('harpoon.ui').nav_file(1) end, { desc = 'Harpoon File 1' })
vim.keymap.set('n', '<C-2>', function() require('harpoon.ui').nav_file(2) end, { desc = 'Harpoon File 2' })
vim.keymap.set('n', '<C-3>', function() require('harpoon.ui').nav_file(3) end, { desc = 'Harpoon File 3' })
vim.keymap.set('n', '<C-4>', function() require('harpoon.ui').nav_file(4) end, { desc = 'Harpoon File 4' })

vim.g.dbs = {
  { name = 'local_mysql', url = 'mysql://root:secret@127.0.0.1:3306' },
  { name = 'local_beneficiarios', url = 'postgresql://postgres:secret@127.0.0.1:5432/beneficiarios' },
  { name = 'local_sqlite', url = 'sqlite:' .. vim.fn.expand '~/.local/share/db.sqlite3' },
}
vim.keymap.set('n', '<leader>db', '<cmd>DBUIToggle<CR>', { desc = '[D]ata[B]ase UI' })

require('kulala').setup {
  global_keymaps = false,
  global_keymaps_prefix = '<leader>R',
  kulala_keymaps_prefix = '',
}

vim.keymap.set('n', '<leader>gg', '<cmd>LazyGit<cr>', { desc = '[G]it' })
vim.keymap.set('n', '<leader>gc', '<cmd>LazyGitFilter<cr>', { desc = '[G]it [C]ommits' })
vim.keymap.set('n', '<leader>gf', '<cmd>LazyGitFilterCurrentFile<cr>', { desc = '[G]it [F]ile' })

require('laravel').setup {}
vim.keymap.set('n', '<leader>ll', function() Laravel.pickers.laravel() end, { desc = 'Laravel: Open Laravel Picker' })
vim.keymap.set('n', '<c-g>', function() Laravel.commands.run 'view:finder' end, { desc = 'Laravel: Open View Finder' })
vim.keymap.set('n', '<leader>la', function() Laravel.pickers.artisan() end, { desc = 'Laravel: Artisan Commands' })
vim.keymap.set('n', 'gf', function()
  local ok, res = pcall(function()
    if Laravel.app('gf').cursorOnResource() then return "<cmd>lua Laravel.commands.run('gf')<cr>" end
  end)
  if not ok or not res then return 'gf' end
  return res
end, { expr = true, noremap = true })

require('flutter-tools').setup {}
require('telescope').load_extension 'flutter'
vim.keymap.set('n', '<leader>fe', ':FlutterEmulators<CR>', { desc = '[F]lutter [E]mulators' })
vim.keymap.set('n', '<leader>fd', ':FlutterDebug<CR>', { desc = '[F]lutter [D]ebug' })
vim.keymap.set('n', '<leader>ff', ':Telescope flutter commands<CR>', { desc = '[F]lutter [P]roject commands' })

require('obsidian').setup {
  legacy_commands = false,
  workspaces = {
    { name = 'personal', path = '~/vaults/personal' },
    { name = 'work', path = '~/vaults/work' },
  },
}
vim.keymap.set('n', '<leader>on', '<cmd>Obsidian new<cr>', { desc = '[O]bsidian [N]ew note' })
vim.keymap.set('n', '<leader>os', '<cmd>Obsidian search<cr>', { desc = '[O]bsidian [S]earch' })
vim.keymap.set('n', '<leader>ob', '<cmd>Obsidian backlinks<cr>', { desc = '[O]bsidian [B]acklinks' })
vim.keymap.set('n', '<leader>ot', '<cmd>Obsidian today<cr>', { desc = '[O]bsidian [T]oday note' })

-- vim: ts=2 sts=2 sw=2 et
