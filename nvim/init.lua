require("settings")
require("plugins")

-- =================================================================================

require("rose-pine.config").options.dark_variant = "moon"
local pallete = require('rose-pine.palette')
pallete.pine = '#8981d6'
pallete.base = '#232136'

require('rose-pine').setup({
	dark_variant = 'moon',
	styles = {
        bold = false,
        italic = false,
        transparency = false,
    },

	highlight_groups = {
        Macro = {fg = 'rose'},
        ['@constant'] = {fg = pallete.iris, link = ""},
        ['@constructor'] = {fg = pallete.rose},
        ['@keyword'] = {fg = pallete.pine, link = ""},
        ['@field'] = {fg = pallete.text, link = ""},
        ['@repeat'] = {fg = pallete.pine, link = ""},
        ['@conditional'] = {fg = pallete.pine, link = ""},
        ['@exception'] = {fg = pallete.pine, link = ""},
        ['@operator'] = {fg = pallete.pine, link = ""},
        ['@delimiter'] = {fg = pallete.muted},
        ['@keyword.operator'] = {fg = pallete.pine},
        ['@keyword.directive'] = {fg = pallete.pine},
        ['@keyword.directive.define'] = {fg = pallete.pine},
        ['@keyword.import'] = {fg = pallete.pine},
        ['@keyword.return'] = {fg = pallete.pine},
        ['@boolean'] = {fg = pallete.pine},
        ['@include'] = {fg = pallete.pine},
        ['@string.escape'] = {fg = pallete.pine},
        ['@variable.member'] = {fg = pallete.text},
        ['@property'] = {fg = pallete.text},
        ['@module'] = {fg = pallete.foam},
        ['@function.method.call'] = {fg = pallete.rose},
        TelescopeMatching = {fg = pallete.gold},
        TelescopeNormal = {fg = pallete.text},
        StatusLineNC = {blend = 0},
        TreesitterContext = {bg = pallete.base},
        TreesitterContextLineNumber = {fg = pallete.muted, bg = pallete.base},
        -- TreesitterContextSeparator = {fg = pallete.muted, bg = pallete.base},
        TreesitterContextBottom = {underline = true, sp = pallete.muted},
        TreesitterContextLineNumberBottom = {underline = true, sp = pallete.muted},
	}
})

vim.cmd('colorscheme rose-pine')

local region_bg = '#595296'
vim.api.nvim_set_hl(0, "RegionFoldIcon", { fg = pallete.gold, bg = region_bg, bold = true })
vim.api.nvim_set_hl(0, "RegionFoldTitle", { fg = pallete.foam, bg = region_bg, bold = true })
vim.api.nvim_set_hl(0, "RegionFoldMeta", { fg = pallete.iris, bg = region_bg, italic = true, })
vim.api.nvim_set_hl(0, "Folded", { bg = region_bg })
vim.api.nvim_set_hl(0, "RegionFoldBackground", {link = "Folded"})

-- =================================================================================
-- vim.lsp.set_log_level("debug")

-- vim.lsp.config["jails"] = {
--     cmd = { "jails" },
--     filetypes = { "jai" },
--     root_markers = { "jails.json" },
-- }
-- vim.lsp.enable("jails")

vim.lsp.config["clangd"] = {
    cmd = {"clangd", "--header-insertion=never"},
}
-- vim.lsp.enable("clangd")

vim.diagnostic.config({
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "",
            [vim.diagnostic.severity.WARN] = "",
            [vim.diagnostic.severity.INFO] = "",
            [vim.diagnostic.severity.HINT] = "",
        }
    }
})

-- =================================================================================
local cmp = require("blink.cmp")
cmp.setup({
    keymap = {
        preset = "none",
        ["<Tab>"] = { "select_next", "fallback" },
        ["<S-Tab>"] = { "select_prev", "fallback" },
        -- ["<Esc>"] = { "hide", "fallback" },
        ["<Esc>"] = {
            function ()
                require("blink.cmp").hide()
            end,
            "fallback"
        },
        ["<Enter>"] = { "accept", "fallback" },
        ["<C-Space>"] = { "show", "fallback" },
    },

    completion = {
        list = { selection = { auto_insert = false, preselect = true } },
        accept = { auto_brackets = { enabled = false } },
        documentation = { auto_show = false },
        ghost_text = { enabled = true }
    },

    cmdline = {
        enabled = true,
        keymap = { 
            preset = "inherit",
            -- ["<Enter>"] = { "accept_and_enter", "fallback" },
            ["<Enter>"] = { "fallback" },
            -- ["<Enter>"] = { function ()
            --     local cmd_type = vim.fn.getcmdtype()
            --     if cmd_type == "/" or cmd_type == "?" then
            --         return false
            --     end
            --     return cmp.accept_and_enter()
            -- end, "fallback" },
        },
        sources = { "buffer", "cmdline" },
        completion = {
            list = { selection = { auto_insert = true, preselect = false } },
            menu = { auto_show = true }
        }
    },

    sources = { 
        default = { "buffer", "path" },
        providers = { buffer = { opts = {
            max_async_buffer_size = 1000000,
            max_total_buffer_size = 2000000
        }}}
    },
    fuzzy = { implementation = "rust" }
})

-- =================================================================================

require("nvim-treesitter.install").compilers = { "cl", "clang", "gcc" }

vim.api.nvim_create_autocmd('User', { pattern = 'TSUpdate',
    callback = function()
        require('nvim-treesitter.parsers').jai = {
            install_info = {
                url = "https://github.com/OrangeLightning219/tree-sitter-jai",
                branch = "master",
                -- branch = "less_broken",
            },
        }

        require('nvim-treesitter.parsers').shader = {
            install_info = {
                url = "https://github.com/OrangeLightning219/treesitter-shader",
                branch = "main",
            },
        }
    end
})

vim.api.nvim_create_autocmd("FileType", { pattern = {"jai", "shader", "hlsl"}, callback = function(args) vim.treesitter.start() end })

vim.filetype.add({
    extension = {
        shader = "shader",
    },
})

vim.treesitter.language.register("jai", {"jai"})
vim.treesitter.language.register("shader", {"shader"})

require('nvim-treesitter').install({"c", "cpp", "c_sharp", "bash", "cmake", "css", "dockerfile", "glsl", "hlsl", "html", "jai", "shader",
                                    "java", "javascript", "json", "lua", "make", "markdown", "python", "vim", "yaml"})

require("nvim-treesitter.config").setup({
    highlight = { enable = true, },
    indent = { enable = true },
    textobjects = {
        swap = {
            enable = true,
            swap_next = {
                ["<leader>al"] = "@parameter.inner",
            },
            swap_previous = {
                ["<leader>ah"] = "@parameter.inner",
            },
        },
        move = {
            enable = true,
            set_jumps = true, -- whether to set jumps in the jumplist
            goto_next_start = {
                ["<leader>l"] = "@parameter.inner",
            },
            goto_next_end = {},
            goto_previous_start = {
                ["<leader>h"] = "@parameter.inner",
            },
            goto_previous_end = {},
        },
        select = {
            enable = true,
            lookahead = true,
      
            keymaps = {
              -- You can use the capture groups defined in textobjects.scm
              ["ia"] = "@parameter.inner",
              ["aa"] = "@parameter.outer",
            },
            selection_modes = {
              ['@parameter.inner'] = 'v',
              ['@parameter.outer'] = 'v',
            },
            include_surrounding_whitespace = true,
          },
    },
})

require("vim.treesitter.query").set(
	"markdown",
	"highlights",
	"(fenced_code_block_delimiter) @punctuation.delimiter"
)

local ts_repeat_move = require "nvim-treesitter-textobjects.repeatable_move"
vim.keymap.set({ "n", "x", "o" }, ";", ts_repeat_move.repeat_last_move_next)
vim.keymap.set({ "n", "x", "o" }, ",", ts_repeat_move.repeat_last_move_previous)
vim.keymap.set({ "n", "x", "o" }, "f", ts_repeat_move.builtin_f_expr, { expr = true })
vim.keymap.set({ "n", "x", "o" }, "F", ts_repeat_move.builtin_F_expr, { expr = true })
vim.keymap.set({ "n", "x", "o" }, "t", ts_repeat_move.builtin_t_expr, { expr = true })
vim.keymap.set({ "n", "x", "o" }, "T", ts_repeat_move.builtin_T_expr, { expr = true })

require("treesitter-context").setup({
    line_numbers = true,
    mode = "topline",  -- Line used to calculate context. Choices: 'cursor', 'topline'
    -- separator = "-",
})

-- =================================================================================

require("neo-tree").setup({
    filesystem = { filtered_items = { always_show = { ".gitignore", ".ark_ignore", ".ignore", "wiki" } } }
})

-- =================================================================================

require("automaton").setup({})
-- =================================================================================

require('plenary.filetype').add_file('jai')
require('plenary.filetype').add_file('hlsl')
require('plenary.filetype').add_file('shader')
local actions = require('telescope.actions')
require("telescope").setup({
    defaults = {
        mappings = {
            i = {
                ['<C-j>'] = actions.cycle_history_next,
                ['<C-k>'] = actions.cycle_history_prev
            }
        }
    }
})

-- =================================================================================
local conform_util = require("conform.util")
require("conform").setup({ 
    formatters_by_ft = { 
        -- c     = { "clang-format" },
        -- cpp   = { "clang-format" },
        -- h     = { "clang-format" },
        -- hpp   = { "clang-format" },
        -- cc    = { "clang-format" }, 
        cs     = { "csharpier" },
        jai    = { "jai-format" },
        hlsl   = { "clang-format" },
        shader = { "injected" },
    },
    formatters = {
        ["jai-format"] = {
            command = "jai-format",
            -- args = { "-silent", "-to_file", "$FILENAME" },
            args = { "-silent", "-to_stdout", "-from_stdin", "$FILENAME" },
            cwd = conform_util.root_file({ ".jai-format" }),
            stdin = true,
        },
        injected = {
            options = {
                -- Conform creates temporary filenames for injected regions.
                -- Some formatters use the extension to determine the language.
                lang_to_ext = {
                    jai = "jai",
                    hlsl = "hlsl",
                },

                lang_to_formatters = {
                    jai = { "jai-format" },
                    hlsl = { "clang-format" },
                }
            }
        }
    }
})

require("nvim_comment").setup({ comment_empty = false })
require("gitsigns").setup()
require("lualine").setup({ options = { theme = "material" }})
require("todo-comments").setup({
    keywords = {
        PERF = { alt = { "PERFORMANCE", "OPTIMIZE", "MEMORY" } },
        CLEANUP = { alt = { "NOCOMMIT", "nocommit" }, icon = "󰃢 ", color = pallete.love },
    },
})
require("neovim-project").setup({
    projects = {
        os.getenv("GAMEDEV_PATH") .. "/Projects/*",
    },
})
-- =================================================================================

local telescope = require("telescope")
local telescope_builtin = require("telescope.builtin")
local live_grep_jai_modules = function()
    local opts = {
        cwd = os.getenv("GAMEDEV_PATH") .. "/Tools/jai",
        search_dirs = { "modules/", "how_to/" },
    }
    telescope_builtin.live_grep(opts)
end

local find_files_jai_modules = function()
    local opts = require('telescope.themes').get_dropdown({previewer = false})
    opts.cwd = os.getenv("GAMEDEV_PATH") .. "/Tools/jai"
    opts.search_dirs = { "modules/", "how_to/" }
    telescope_builtin.find_files(opts)
end

vim.keymap.set("n", "<leader>jt", live_grep_jai_modules, { desc = "Live grep in jai modules" })
vim.keymap.set("n", "<leader>jf", find_files_jai_modules, { desc = "Fuzzy find files in jai modules" })