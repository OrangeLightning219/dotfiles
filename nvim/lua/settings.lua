vim.cmd([[
    syntax on
]])

vim.g.mapleader = " "

vim.g.nobackup = true
vim.g.neovide_remember_window_size = true
vim.g.neovide_opacity = 1
vim.g.neovide_normal_opacity = 1
vim.g.neovide_scroll_animation_length = 0.4
-- vim.g.neovide_refresh_rate = 165
-- vim.g.neovide_profiler = true
vim.g.delimitMate_expand_cr = 1

vim.opt.wrap = true
vim.opt.swapfile = false
vim.opt.laststatus = 2
vim.opt.autoread = true
vim.opt.hlsearch = false
vim.opt.hidden = true
vim.opt.errorbells = false
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.scrolloff = 10
vim.opt.termguicolors = true
vim.opt.completeopt = "menu,menuone,noselect"
vim.opt.background = "dark"
vim.opt.mouse = "a"
vim.opt.clipboard:append("unnamedplus")
vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.tabstop = 4
vim.opt.smarttab = true
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4

vim.opt.linebreak = true
vim.opt.number = true
vim.opt.signcolumn = "yes"
vim.opt.pumheight = 10
vim.opt.concealcursor = ""

vim.opt.foldmethod = "marker"
vim.opt.foldmarker = "#region,#endregion"
vim.opt.foldenable = true
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = -1
vim.opt.fillchars:append({fold = " "})
vim.opt.foldtext = "v:lua.make_folded_header()"

vim.opt.conceallevel = 2
vim.opt.concealcursor = "n"

vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions,resize,globals"

-- vim.opt.guifont = { "FiraCode Nerd Font", ":h14" }
vim.opt.guifont = { "BerkeleyMono Nerd Font", ":h14" }
-- vim.opt.guifont = { "CaskaydiaCove NF", ":h12" }
-- vim.opt.guifont = { "JetBrainsMono NF", ":h12" }

local keymap = vim.api.nvim_set_keymap
local options = { noremap = true }

keymap("n", "<Up>", "", options)
keymap("i", "<Up>", "", options)
keymap("n", "<Down>", "", options)
keymap("i", "<Down>", "", options)
keymap("n", "<Right>", "", options)
keymap("i", "<Right>", "", options)
keymap("n", "<Left>", "", options)
keymap("i", "<Left>", "", options)

keymap("n", "j", "gj", options)
keymap("v", "j", "gj", options)
keymap("n", "k", "gk", options)
keymap("v", "k", "gk", options)

keymap("n", "<C-u>",      "<C-u>zz", options)
keymap("i", "<C-u>",      "<C-u>zz", options)
keymap("n", "<C-d>",      "<C-d>zz", options)
keymap("i", "<C-d>",      "<C-d>zz", options)
keymap("n", "<leader>r",  "@:", options)
keymap("n", "<C-h>",      "<C-w>h", options)
keymap("n", "<C-l>",      "<C-w>l", options)
keymap("n", "<C-j>",      "<C-w>j", options)
keymap("n", "<C-k>",      "<C-w>k", options)
keymap("n", "<leader>s",  "<C-w>x", options)

options.silent = true

keymap("n", "<leader>1", ":Neotree toggle<CR>", options)

keymap("n", "<leader>n",  "<cmd>lua vim.lsp.buf.rename()<CR>", options)
keymap("i", "<C-k>",      "<cmd>lua vim.lsp.buf.signature_help()<CR>", options)
keymap("n", "<leader>gr", ":Telescope lsp_references<CR>", options)
keymap("n", "<leader>gd", ":Telescope lsp_definitions<CR>", options)
keymap("n", "<leader>f",  "<cmd>lua require('telescope.builtin').find_files(require('telescope.themes').get_dropdown({previewer = false}))<CR>", options)
keymap("n", "<leader>t",  ":Telescope live_grep<CR>", options)
keymap("n", "<leader>d",  ":Telescope diagnostics<CR>", options)
-- keymap("n", "<leader>e",  "<cmd>lua vim.diagnostic.open_float()<CR>", options)
keymap("n", "<leader>w",  ":Telescope neovim-project history<CR>", options)
-- keymap("n", "<leader>a",  ":EvenSplits<CR>", options)
keymap("n", "<leader>gg", ":LazyGitCurrentFile<CR>", options)

keymap("n", "<F5>", ":wa<CR>:Automaton tasks default<CR>", options)
keymap("i", "<F5>", "<Cmd>:wa<CR><Cmd>:Automaton tasks default<CR>", options)
keymap("n", "<F8>", ":wa<CR>:Automaton tasks run_debug<CR>", options)
keymap("i", "<F8>", "<Cmd>:wa<CR><Cmd>:Automaton tasks run_debug<CR>", options)
keymap("n", "<F7>", ":wa<CR>:Automaton tasks run_release<CR>", options)
keymap("i", "<F7>", "<Cmd>:wa<CR><Cmd>:Automaton tasks run_release<CR>", options)

keymap("n", "<M-/>", ":CommentToggle<CR>", options)
keymap("i", "<M-/>", "<Cmd>:CommentToggle<CR>", options)
keymap("v", "<M-/>", ":CommentToggle<CR>", options)

keymap("n", "<C-s>", ":wa!<CR>", options)
keymap("i", "<C-s>", "<Cmd>:wa!<CR>", options)

keymap("n", "<M-.>",     ":try <bar> cn <bar> catch <bar> cfirst <bar> endtry<CR>", options)
keymap("i", "<M-.>",     "<Cmd>:try <bar> cn <bar> catch <bar> cfirst <bar> endtry<CR>", options)
keymap("n", "<M-,>",     ":try <bar> cp <bar> catch <bar> clast <bar> endtry<CR>", options)
keymap("i", "<M-,>",     ":try <bar> cp <bar> catch <bar> clast <bar> endtry<CR>", options)
keymap("n", "<leader>q", ":q<CR>", options)
keymap("n", "<leader>cq", ":cclose<CR>", options)
keymap("n", "<leader>jf", ":JaiFormat<CR>", options)

local function even_splits()
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-w>=", true, false, true), "n", false)
end

vim.api.nvim_create_user_command("EvenSplits", even_splits, {nargs = 0, desc = ""}) 

vim.o.errorformat = ""
vim.o.errorformat = vim.o.errorformat .. "%f:%l\\,%c:\\ Warning:\\ %m,"
vim.o.errorformat = vim.o.errorformat .. "%f:%l\\,%c:\\ Error:\\ %m"

local function format(args)
    require("conform").format({ bufnr = args.buf })
end

local function highlight_yank(args)
    vim.highlight.on_yank({timeout = 350})
end

-- Region highlight stuff
local region_cache = {}
local insert_cursor = nil
-- Keep track of the cursor during Insert mode.
local function update_insert_cursor()
    local win = vim.api.nvim_get_current_win()
    local cursor = vim.api.nvim_win_get_cursor(win)

    insert_cursor = {
        win = win,
        buf = vim.api.nvim_win_get_buf(win),
        row = cursor[1] - 1,
    }
end

commands = {
    {events = {"User"}, patterns = {"SessionSavePre"}, command = "cclose"},
    -- {events = {"BufWritePost"}, patterns = {"*.jai"}, command = "JaiFormat"},
    {events = {"BufWritePre"}, patterns = {"*"}, callback = format},
    {events = {"BufNewFile", "BufReadPre"}, patterns = {"*.go", "*.templ"}, command = "setlocal noet ts=4 sw=4 sts=4"},
    {events = {"BufNewFile", "BufReadPre"}, patterns = {"*.templ"}, command = "setlocal nowrap"},
    {events = {"BufEnter", "BufFilePost"}, patterns = {"*.jai", "*.c", "*.cc", "*.cpp", "*.h", "*.hpp", "*.hlsl", "*.shader"}, command = "set commentstring=//\\ %s"},
    {events = {"BufEnter", "BufFilePost"}, patterns = {"*.py", "*.keymap", ".jai-format"}, command = "set commentstring=#\\ %s"},
    -- {events = {"BufEnter", "BufFilePost"}, patterns = {"*.pixel", "*.vertex", "*.compute"}, command = "set filetype=hlsl"},
    {events = {"FileType"}, patterns = {"qf"}, command = "wincmd J"},
    {events = {"TextYankPost"}, patterns = {"*"}, callback = highlight_yank},
    {events = {"InsertEnter", "CursorMovedI"}, callback = update_insert_cursor},
    {events = {"InsertLeave"}, callback = function (e) insert_cursor = nil end},
    {events = {"BufWipeout"}, callback = function (e) region_cache[e.buf] = nil end},
}

local autocommand_group = vim.api.nvim_create_augroup('auto_commands', {})

for _, c in ipairs(commands) do
    if c.callback == nil then
        vim.api.nvim_create_autocmd(c.events, {
            command = c.command,
            group = autocommand_group,
            pattern = c.patterns
        })
    else
        vim.api.nvim_create_autocmd(c.events, {
            callback = c.callback,
            group = autocommand_group,
            pattern = c.patterns
        })
    end
end

vim.filetype.add({
    extension = {
        jai = "jai",
        hlsl = "hlsl",
        shader = "hlsl",
        pixel = "hlsl",
        vertex = "hlsl",
        compute = "hlsl"
    }
})

local notify = vim.notify

vim.notify = function(msg, level, opts)
    if level == vim.log.levels.DEBUG then
        return
    end
    return notify(msg, level, opts)
end

local region_namespace = vim.api.nvim_create_namespace("region_headers")

local function display_width(str)
    return vim.fn.strdisplaywidth(str)
end

local function truncate(str, max_width)
    if max_width <= 0 then
        return ""
    end

    if display_width(str) <= max_width then
        return str
    end

    local result = ""
    local budget = max_width - 1

    for i = 0, vim.fn.strchars(str) - 1 do
        local char = vim.fn.strcharpart(str, i, 1)

        if display_width(result .. char) > budget then
            break
        end

        result = result .. char
    end

    return result .. "…"
end

local function parse_regions(buf, tick)
    if region_cache[buf] and region_cache[buf].tick == tick then
        return
    end

    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
    local stack = {}
    local regions = {}

    for row, line in ipairs(lines) do
        local title = line:match("^%s*//%s*#region%s*(.-)%s*$")

        if title then
            stack[#stack + 1] = {
                row = row - 1,
                title = title ~= "" and title or "Region",
                line = line,
                finished = false,
            }

        elseif line:match("^%s*//%s*#endregion%s*$") then
            local region = table.remove(stack)

            if region then
                region.count = (row - 1) - region.row - 1
                region.finished = true
                regions[region.row] = region
            end
        end
    end

    -- Allow temporarily unfinished regions while editing.
    for _, region in ipairs(stack) do
        region.count = #lines - region.row - 1
        region.finished = false
        regions[region.row] = region
    end

    region_cache[buf] = {
        tick = tick,
        regions = regions,
    }
end

local function is_folded(win, row)
    local ok, result = pcall(vim.api.nvim_win_call, win, function()
        return vim.fn.foldclosed(row + 1)
    end)

    if not ok then
        return vim.fn.foldclosed(row + 1) ~= -1
    end

    return result ~= -1
end

local function make_region_header(win, region, icon)
    local info = vim.fn.getwininfo(win)[1]
    if not info then
        return
    end

    local width = math.max(1, info.width - info.textoff)

    local meta = string.format("%d lines", region.count)

    local meta_width = display_width(meta)
    local icon_width = display_width(icon)

    local title_area = math.max(0, width - meta_width - 2)

    local title = truncate(
        region.title,
        math.max(0, title_area - icon_width)
    )

    local title_width = icon_width + display_width(title)
    local left = math.floor((title_area - title_width) / 2)
    local right = math.max(
        0,
        width - meta_width - left - title_width
    )

    local result = {
        { string.rep(" ", left), "RegionFoldBackground" },
        { icon, "RegionFoldIcon" },
        { title, "RegionFoldTitle" },
        { string.rep(" ", right), "RegionFoldBackground" },
        { meta, "RegionFoldMeta" },
    }

    return result
end

local function make_unfolded_header(buf, win, row, region)
    local icon = "▾ "
    local header = make_region_header(win, region, icon)
    vim.api.nvim_buf_set_extmark(buf, region_namespace, row, 0, {
        end_col = #region.line,
        conceal = "",
        hl_eol = true,
        virt_text = header,
        virt_text_pos = "overlay",
        hl_mode = "replace",
        priority = 200,
        ephemeral = true,
    })

    if region.finished then
        local info = vim.fn.getwininfo(win)[1]
        vim.api.nvim_buf_set_extmark(buf, region_namespace, row + region.count + 1, 0, {
            end_col = -1,
            conceal = "",
            hl_eol = true,
            virt_text = {{string.rep(" ", info.width), "RegionFoldBackground"}},
            virt_text_pos = "overlay",
            hl_mode = "replace",
            priority = 200,
            ephemeral = true,
        })
    end
end

_G.make_folded_header = function()
    local line = vim.fn.getline(vim.v.foldstart)
    local title = line:match("^%s*//%s*#region%s*(.-)%s*$")
        or line

    if title == "" then
        title = "Region"
    end

    local count = vim.v.foldend - vim.v.foldstart - 1

    local region = {
        title = title,
        count = count;
    }

    local icon = "▸ "
    local win = vim.api.nvim_get_current_win()
    local header = make_region_header(win, region, icon)
    return header
end

local function get_region_data(buf)
    local tick = vim.api.nvim_buf_get_changedtick(buf)

    if not region_cache[buf] or region_cache[buf].tick ~= tick then
        parse_regions(buf, tick)
    end

    return region_cache[buf]
end

vim.api.nvim_set_decoration_provider(region_namespace, {
    on_win = function(_, win, buf, topline, botline)
        local data = get_region_data(buf)
        if not data then
            return
        end

        for _, region in pairs(data.regions) do
            local region_start = region.row
            local region_end = region_start + region.count

            if (region_start >= topline and region_start <= botline) or
               (region_end >= topline and region_end <= botline) then

                local editing = insert_cursor
                    and insert_cursor.win == win
                    and insert_cursor.buf == buf
                    and insert_cursor.row == region.row

                local folded = is_folded(win, region.row)

                if not editing and not folded then
                    make_unfolded_header(buf, win, region.row, region)
                end
            end

        end
    end,
})