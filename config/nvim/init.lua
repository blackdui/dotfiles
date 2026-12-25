-- Set <space> as the leader key
-- See `:h mapleader`
-- NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '

-- OPTIONS
--
-- See `:h vim.o`
-- NOTE: You can change these options as you wish!
-- For more options, you can see `:h option-list`
-- To see documentation for an option, you can use `:h 'optionname'`, for example `:h 'number'`
-- (Note the single quotes)

vim.o.number = true -- Show line numbers in a column.

-- Show line numbers relative to where the cursor is.
-- Affects the 'number' option above, see `:h number_relativenumber`.
vim.o.relativenumber = true

-- Sync clipboard between OS and Neovim. Schedule the setting after `UIEnter` because it can
-- increase startup-time. Remove this option if you want your OS clipboard to remain independent.
-- See `:h 'clipboard'`
vim.api.nvim_create_autocmd('UIEnter', {
    callback = function()
        vim.o.clipboard = 'unnamedplus'
    end,
})

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.cursorline = true -- Highlight the line where the cursor is on.
vim.o.scrolloff = 10 -- Keep this many screen lines above/below the cursor.
vim.o.list = true -- Show <tab> and trailing spaces.

-- If performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s). See `:h 'confirm'`
vim.o.confirm = true
vim.o.expandtab = true
vim.o.termguicolors = true
vim.o.winborder = 'single'

-- KEYMAPS
--
-- See `:h vim.keymap.set()`, `:h mapping`, `:h keycodes`

-- Use <Esc> to exit terminal mode
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')

-- Map <A-j>, <A-k>, <A-h>, <A-l> to navigate between windows in any modes
vim.keymap.set({ 't', 'i' }, '<A-h>', '<C-\\><C-n><C-w>h')
vim.keymap.set({ 't', 'i' }, '<A-j>', '<C-\\><C-n><C-w>j')
vim.keymap.set({ 't', 'i' }, '<A-k>', '<C-\\><C-n><C-w>k')
vim.keymap.set({ 't', 'i' }, '<A-l>', '<C-\\><C-n><C-w>l')
vim.keymap.set({ 'n' }, '<A-h>', '<C-w>h')
vim.keymap.set({ 'n' }, '<A-j>', '<C-w>j')
vim.keymap.set({ 'n' }, '<A-k>', '<C-w>k')
vim.keymap.set({ 'n' }, '<A-l>', '<C-w>l')

vim.keymap.set({ 'n' }, '<leader>ec', ':e %:h<cr>')
vim.keymap.set({ 'n' }, '<leader>w', ':w<cr>')
vim.keymap.set({ 'n' }, '<leader>q', ':q<cr>')
vim.keymap.set({ 'i' }, 'jk', '<ESC>')
vim.keymap.set({ 'n' }, '<leader>ev', ':e ~/.config/nvim/init.lua<cr>')
vim.keymap.set({ 'n' }, '<leader>fg', ':FzfLua grep<cr>')
vim.keymap.set({ 'n' }, '<leader>fi', ':FzfLua builtin<cr>')
vim.keymap.set({ 'n' }, '<leader>db', ':DapToggleBreakpoint<cr>')
vim.keymap.set({ 'n' }, '<leader>dc', ':DapContinue<cr>')
vim.keymap.set({ 'n' }, '<leader>di', ':DapStepInto<cr>')
vim.keymap.set({ 'n' }, '<leader>do', ':DapStepOver<cr>')
vim.keymap.set('n', '<leader>dO', function() require('dap').step_out() end)
vim.keymap.set('n', '<Leader>dl', function() require('dap').run_last() end)
vim.keymap.set('n', '<Leader>dm', function() require('dap').set_breakpoint(nil, nil, vim.fn.input('Log point message: ')) end)
vim.keymap.set('n', '<Leader>dr', ':DapToggleRepl<cr>')
vim.keymap.set({'n', 'v'}, '<Leader>dh', function()
    require('dap.ui.widgets').hover(nil, {width = 80, height=25, border='single'})
end)
vim.keymap.set('n', '<Leader>df', function()
    local widgets = require('dap.ui.widgets')
    widgets.centered_float(widgets.frames)
end)
vim.keymap.set('n', '<Leader>ds', function()
    local widgets = require('dap.ui.widgets')
    widgets.centered_float(widgets.scopes)
end)


-- AUTOCOMMANDS (EVENT HANDLERS)
--
-- See `:h lua-guide-autocommands`, `:h autocmd`, `:h nvim_create_autocmd()`

-- Highlight when yanking (copying) text.
-- Try it with `yap` in normal mode. See `:h vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    callback = function()
        vim.hl.on_yank()
    end,
})

-- USER COMMANDS: DEFINE CUSTOM COMMANDS
--
-- See `:h nvim_create_user_command()` and `:h user-commands`

-- Create a command `:GitBlameLine` that print the git blame for the current line
vim.api.nvim_create_user_command('GitBlameLine', function()
    local line_number = vim.fn.line('.') -- Get the current line number. See `:h line()`
    local filename = vim.api.nvim_buf_get_name(0)
    print(vim.system({ 'git', 'blame', '-L', line_number .. ',+1', filename }):wait().stdout)
end, { desc = 'Print the git blame for the current line' })


-- PLUGINS
--
-- See `:h :packadd`, `:h vim.pack`

-- Add the "nohlsearch" package to automatically disable search highlighting after
-- 'updatetime' and when going to insert mode.
vim.cmd('packadd! nohlsearch')

-- Install third-party plugins via "vim.pack.add()".
vim.pack.add({
    -- Quickstart configs for LSP
    'https://github.com/neovim/nvim-lspconfig',
    -- Fuzzy picker
    'https://github.com/ibhagwan/fzf-lua',
    -- Autocompletion
    'https://github.com/nvim-mini/mini.completion',
    -- Enhanced quickfix/loclist
    'https://github.com/stevearc/quicker.nvim',
    -- Git integration
    'https://github.com/lewis6991/gitsigns.nvim',
    {
        src = 'https://github.com/kylechui/nvim-surround',
    },
    'https://github.com/mfussenegger/nvim-dap',
    'https://github.com/mason-org/mason.nvim',
    'https://github.com/mg979/vim-visual-multi',
    'https://github.com/EdenEast/nightfox.nvim',
})

require('fzf-lua').setup { fzf_colors = true }
require('mini.completion').setup {}
require('quicker').setup {}
require('gitsigns').setup {}
require('mason').setup {}
require('vim._core.ui2').enable()

vim.lsp.codelens.enable(true)
vim.lsp.config('*', {
    on_attach = function(client, bufnr)
        local opts = { buffer = bufnr, noremap = true, silent = true }
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    end,
})
-- lsp config
vim.lsp.config('clangd', {
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--completion-style=detailed",
        "--header-insertion=never",
        "--compile-commands-dir=./",
    },
})
vim.lsp.enable('clangd')

vim.lsp.config('rust-analyzer', {
    cmd = {
        "rust-analyzer",
    },
    filetypes = {'rust'},
    root_markers = {'Cargo.toml', 'rust-project.json'},
    settings = {
        checkOnSave = { enable = true },
        lens = {
            enable = true,
            references = true,
            methodReferences = true,
            implementations = true,
            run = true,
            debug = true,
        },
    },
})
vim.lsp.enable('rust-analyzer')

vim.lsp.config('lua_ls', {
    cmd = { 'lua-language-server' },
    filetypes = { 'lua' },
    root_markers = {
        '.luarc.json',
        '.luarc.jsonc',
        '.luacheckrc',
        '.stylua.toml',
        '.git',
    },
    settings = {
        Lua = {
            runtime = { version = 'LuaJIT' , path = { "lua/?.lua", "lua/?/init.lua" } },
            diagnostics = {
                -- Get the language server to recognize the `vim` global
                globals = {'vim'},
            },
            workspace = {
                    library = { "/usr/local/share/nvim/runtime/", "{3rd}/luv/library" },
                    checkThirdParty = false,
            },
            codeLens = { enable = false}
        },
    },
})
vim.lsp.enable('lua_ls')
-- dap config
local dap = require('dap')
dap.adapters.codelldb = {
    type = 'executable',
    -- codelldb 1.11.5
    command = 'codelldb',
}
dap.adapters.gdb = {
    type = 'executable',
    command = "gdb",
    args = {
        "--quiet", "--interpreter=dap", "--eval-command", "set print pretty on",
        "--eval-command", "set disassembly-flavor intel",
    }
}
dap.adapters.rust_gdb = {
    type = 'executable',
    command = "rust-gdb",
}
dap.configurations.c = {
    {
        type = 'gdb',
        request = 'launch',
        name = 'launch gdb to debug.',
        program = function()
            return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
        end,
        cwd = '${workspaceFolder}',
        args = {''},
    },
    {
        type = 'gdb',
        name = 'attach to gdb server.',
        request = 'attach',
        target = 'localhost:1234',
    },
    {
        type = 'codelldb',
        request = 'launch',
        name = 'launch codelldb to debug.',
        program = function()
            return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
        end,
        cwd = '${workspaceFolder}',
        args = {''},
        terminal = 'integrated',
    },
}
dap.configurations.rust = {
    {
        type = 'rust_gdb',
        request = 'launch',
        name = 'launch rust_gdb to debug.',
        program = function()
            return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
        end,
        cwd = '${workspaceFolder}',
        args = {''},
    },
}
dap.configurations.asm =  dap.configurations.c
dap.configurations.cpp = dap.configurations.c
dap.listeners.after['event_terminated']['codelldb'] = function(session, body)
    os.execute("sleep 0.1")
end
dap.listeners.before['event_terminated']['gdb'] = function(session, body)
    dap.disconnect()
end
-- netrw
vim.g.netrw_list_hide = '\\.o$'
-- Color Scheme
vim.cmd('colorscheme nightfox')
