local treesitter = require('nvim-treesitter')

local parsers = { 'c', 'lua', 'vim', 'vimdoc', 'query', 'c_sharp', 'rust', 'python', 'groovy'}

treesitter.setup({
    install_dir = vim.fn.stdpath('data') .. '/site',
    --install = { 'c', 'lua', 'vim', 'vimdoc', 'query', 'c_sharp', 'rust', 'python', 'groovy'},

    vim.api.nvim_create_autocmd('FileType', {
        pattern = parsers,
        --pattern = { 'c', 'lua', 'vim', 'vimdoc', 'query', 'c_sharp', 'rust', 'python', 'groovy' },

        callback = function()
            -- syntax highlighting, provided by Neovim
            vim.treesitter.start()
            -- folds, provided by Neovim (I don't like folds)
            -- vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
            -- vim.wo.foldmethod = 'expr'
            -- indentation, provided by nvim-treesitter
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
    })
})

treesitter.install(parsers)

vim.treesitter.language.register('lua', 'pico8')

-- ===============================

require('treesitter-context').setup ({
    enable = true, -- Enable this plugin (Can be enabled/disabled later via commands)
    multiwindow = false, -- Enable multiwindow support.
    max_lines = 0, -- How many lines the window should span. Values <= 0 mean no limit.
    min_window_height = 0, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
    line_numbers = true,
    multiline_threshold = 20, -- Maximum number of lines to show for a single context
    trim_scope = 'outer', -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
    mode = 'cursor',  -- Line used to calculate context. Choices: 'cursor', 'topline'
    -- Separator between context and content. Should be a single character string, like '-'.
    -- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
    separator = nil,
    zindex = 20, -- The Z-index of the context window
    on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
})
