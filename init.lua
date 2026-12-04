-- require("options")
-- require("keymaps")
-- require("config.lazy")
-- require("lazy").setup("plugins")

--[[
-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
-- vim.g.mapleader = " "
-- vim.g.maplocalleader = "\\"

-- Setup lazy.nvim
require("lazy").setup({
  spec = {
    -- add your plugins here
    { "calind/selenized.nvim" }
  },
  -- Configure any other settings here. See the documentation for more details.
  -- colorscheme that will be used when installing plugins.
  install = { colorscheme = { "habamax" } },
  -- automatically check for plugin updates
  checker = { enabled = false },
})
--]]

-- vim.cmd.colorscheme("selenized")

vim.treesitter.query.set('go', 'injections', [[
  ((raw_string_literal
    (raw_string_literal_content) @injection.content)
    (#set! injection.language "sql"))
]])

vim.g.have_nerd_font = true

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.wrap = false
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.autoindent = true -- indent at the same level of the previous line
vim.opt.shiftround = true -- round indents to multiple of shiftwidth

-- vim.opt.scrolloff = 999
vim.wo.scrolloff = 4

vim.opt.background = "dark" -- Assume a dark background
-- colorscheme selenized
vim.opt.encoding = "utf-8"  -- The encoding displayed
-- scriptencoding utf-8
-- vim.opt.nojoinspaces			-- One space between sentences not two
-- vim.opt.shortmess+="cfilmnrxoOtT"	-- abbrev. of messages (avoids 'hit enter')
-- vim.opt.virtualedit = "onemore"	-- allow for cursor beyond last character
vim.opt.history = 10000
vim.opt.clipboard = "unnamed" -- Yanks go on clipboard instead.
vim.opt.autowrite = true      -- Writes on make/shell commands
vim.opt.cursorline = true     -- Highlight the line the cursor is on
vim.opt.errorbells = false
vim.opt.visualbell = true
-- vim.opt.t_vb=
vim.opt.virtualedit = "block" -- Allow for block cursor in visual mode
vim.opt.inccommand = "split"  -- Show live preview of substitution

vim.opt.incsearch = true      -- find as you type search
vim.opt.hlsearch = true       -- highlight search terms
vim.opt.ignorecase = true     -- case insensitive search
vim.opt.smartcase = true      -- case sensitive when uc present
vim.opt.winminheight = 0      -- windows can be 0 line high
vim.opt.smarttab = true       -- sw at the start of the line, sts everywhere else

vim.opt.timeoutlen = 1200     -- A little bit more time for macros
vim.opt.ttimeoutlen = 50      -- Make Esc work faster
vim.opt.wildmenu = true       -- show list instead of just completing
-- vim.opt.wildmode = "longest,list:longest" -- tab completion like zsh's
vim.opt.wildmode = "longest:full,full"
vim.opt.gdefault = true -- the /g flag on :s substitutions by default

vim.opt.diffopt = "filler,vertical,inline:word"
vim.opt.termguicolors = true

-- Save undo history
vim.opt.undofile = true

-- Enable per project settings
vim.opt.exrc = true   -- load .nvim.lua / .nvimrc / .exrc from CWD
vim.opt.secure = true -- don't run shell commands from those files

-- Enable mouse mode, can be useful for resizing splits for example!
vim.opt.mouse = "a"

-- Keep signcolumn on by default
vim.opt.signcolumn = "yes"

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
-- Displays which-key popup sooner
-- vim.opt.timeoutlen = 300

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false
vim.opt.showcmd = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
--
--  Notice listchars is set using `vim.opt` instead of `vim.o`.
--  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
--   See `:help lua-options`
--   and `:help lua-options-guide`
-- vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- new in Neovim 0.12
vim.opt.autocomplete = true
vim.opt.winborder = 'rounded' -- default border for floats (LSP hover, etc.)
vim.opt.pumborder = 'rounded'
vim.opt.pummaxwidth = 40
vim.opt.completeopt = 'menu,menuone,noselect'

--  See `:help vim.keymap.set()`

-- Accept the highlighted completion popup entry with Tab/Enter
vim.keymap.set('i', '<Tab>', function()
  return vim.fn.pumvisible() == 1 and '<C-y>' or '<Tab>'
end, { expr = true })
vim.keymap.set('i', '<CR>', function()
  return vim.fn.pumvisible() == 1 and '<C-y>' or '<CR>'
end, { expr = true })

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set("n", "<leader>/", "<cmd>nohlsearch<CR>", { silent = true, desc = "Clear [H]ighlights" })

vim.keymap.set("n", "z0", "zcz0", { noremap = true, silent = true, desc = "Open fold" })

-- Copy relative file path to clipboard
vim.keymap.set("n", "<leader>cp", function()
  local path = vim.fn.fnamemodify(vim.fn.expand("%"), ":~:.")
  vim.fn.setreg("+", path)
  vim.notify(path, vim.log.levels.INFO, { title = "Copied path" })
end, { desc = "[C]opy file [P]ath" })

-- generate a lowercase UUID
vim.keymap.set('i', '<leader>uid', function()
  local uuid = vim.fn.system('uuidgen'):gsub('%s+', ''):lower()
  vim.api.nvim_put({ uuid }, 'c', true, true)
end)

-- hyphen (-): compound words, e.g. "well-known"
-- en dash (–): ranges, e.g. "pages 10–20"; connects compound modifiers, e.g. "New York–London flight"
-- em dash (—): parenthetical or interruptive breaks, e.g. "the result — surprisingly — was correct"
vim.keymap.set('i', '<leader>-', '–', { desc = "Insert en dash" })
vim.keymap.set('i', '<leader>_', '—', { desc = "Insert em dash (shift dash key)" })

-- Load the current PR's changed files into the quickfix list
vim.api.nvim_create_user_command("PrFiles", function()
  vim.system({ "gh", "pr", "diff", "--name-only" }, { text = true }, function(obj)
    if obj.code ~= 0 then
      vim.schedule(function()
        vim.notify("PrFiles: " .. obj.stderr, vim.log.levels.ERROR)
      end)
      return
    end
    local files = vim.split(obj.stdout, "\n", { trimempty = true })
    vim.schedule(function()
      vim.fn.setqflist(vim.tbl_map(function(f) return { filename = f } end, files), "r")
      vim.cmd.copen()
    end)
  end)
end, { desc = "Load PR changed files into quickfix" })

-- Diagnostic keymaps
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })
-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- vim.keymap.set("n", "<F1>", "<ESC>", { noremap = true, silent = true, desc = "Escape" })

vim.cmd([[
function! ToggleBg()
	if &background == 'dark'
		set bg=light
	else
		set bg=dark
	endif
endfunc

function! ToggleNumbers()
	if(&relativenumber == 1)
		set norelativenumber
	else
		set relativenumber
	endif
endfunc

noremap <F1> <Esc>
nnoremap <F2> :call ToggleBg()<cr>
nnoremap <F3> :call ToggleNumbers()<cr>
nnoremap <F4> :ToggleWhitespace<cr>
nnoremap <F5> :UndotreeToggle<cr>

vnoremap < <gv
vnoremap > >gv
cnoremap cwd lcd %:p:h
cnoremap cd. lcd %:p:h

cnoremap cpwd lcd %:p:h/..
cnoremap cpd. lcd %:p:h/..

cnoremap <expr> %% getcmdtype() == ':' ? expand('%:h').'/' : '%%'

let g:projectionist_heuristics = {
	\ '*.go': {
	\   '*.go': {
	\       'alternate': '{}_test.go',
	\       'type': 'source'
	\   },
	\   '*_test.go': {
	\       'alternate': '{}.go',
	\       'type': 'test'
	\   },
	\ },
	\ '*.sql': {
	\   '*.up.sql': {
	\       'alternate': '{}.down.sql',
	\       'type': 'source'
	\   },
	\   '*.down.sql': {
	\       'alternate': '{}.up.sql',
	\       'type': 'source'
	\   },
	\ }
\ }

augroup templates
	autocmd!
	autocmd BufNewFile *.* silent! execute '0r '.stdpath('config').'/templates/template.'.expand("<afile>:e")
	autocmd BufNewFile * %substitute#\[:VIM_EVAL:\]\(.\{-\}\)\[:END_EVAL:\]#\=eval(submatch(1))#ge
augroup END

augroup zips
	autocmd!
	autocmd BufReadCmd *.jar,*.xpi,*.sar,*.war,*.ear,*.mar,*.aar,*.ipa,*.epub call zip#Browse(expand("<amatch>"))
augroup END

augroup plists
	autocmd!
	autocmd BufReadCmd *.cat call plist#Read(1) | call plist#ReadPost()
augroup end

augroup fileconfigs
	autocmd!
	autocmd FileType xml setlocal equalprg=xmllint\ --format\ --recover\ -\ 2>/dev/null
	autocmd BufNewFile,BufRead *.rfc setlocal filetype=markdown
	autocmd BufNewFile,BufRead *.mdx setlocal filetype=markdown
augroup END

function! CopyMatches(reg)
	let hits = []
	%s//\=len(add(hits, submatch(0))) ? submatch(0) : ''/ge
	let reg = empty(a:reg) ? '+' : a:reg
	execute 'let @'.reg.' = join(hits, "\n") . "\n"'
endfunction
command! -register CopyMatches call CopyMatches(<q-reg>)

let g:markdown_fenced_languages = ['html', 'python',
	\ 'bash=sh', 'go', 'json', 'javascript', 'sql', 'zsh', 'vim', 'proto']
let g:markdown_syntax_conceal = 0
let g:markdown_folding = 1

let g:qs_highlight_on_keys = ['f', 'F', 't', 'T']

au BufWritePre,FileWritePre * if @% !~# '\(://\)' | call mkdir(expand('<afile>:p:h'), 'p') | endif

let g:github_enterprise_urls = ['github.com', 'github.ibm.com']

]])
-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out,                            "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- [[ Configure and install plugins ]]
--
--  To check the current status of your plugins, run
--    :Lazy
--
--  You can press `?` in this menu for help. Use `:q` to close the window
--
--  To update plugins you can run
--    :Lazy update
--
-- NOTE: Here is where you install your plugins.
require("lazy").setup({
  -- NOTE: Plugins can be added with a link (or for a github repo: 'owner/repo' link).
  "tpope/vim-abolish",
  "tpope/vim-characterize",
  "tpope/vim-dadbod",
  {
    'kristijanhusak/vim-dadbod-ui',
    dependencies = {
      { 'tpope/vim-dadbod', lazy = true },
      { 'kristijanhusak/vim-dadbod-completion', ft = { 'sql', 'mysql', 'plsql' }, lazy = true }, -- Optional
    },
    cmd = {
      'DBUI',
      'DBUIToggle',
      'DBUIAddConnection',
      'DBUIFindBuffer',
    },
    init = function()
      -- Your DBUI configuration
      vim.g.db_ui_use_nerd_fonts = 1
    end,
  },
  "tpope/vim-dispatch",
  "tpope/vim-eunuch",
  "tpope/vim-git",
  "tpope/vim-markdown",
  "tpope/vim-obsession",
  "tpope/vim-projectionist",
  "tpope/vim-repeat",
  "tpope/vim-rhubarb",
  "tpope/vim-scriptease",
  "tpope/vim-sensible",
  "tpope/vim-speeddating",
  "tpope/vim-surround",
  "tpope/vim-unimpaired",
  "tpope/vim-vinegar",
  "junegunn/gv.vim",
  "junegunn/goyo.vim",
  "junegunn/limelight.vim",
  "github/copilot.vim",
  {
    "junegunn/vim-easy-align",
    lazy = false,
    keys = {
      { "yga", "<Plug>(EasyAlign)", silent = true, desc = "Align [a]round" },
      { "ga",  "<Plug>(EasyAlign)", mode = "x",    silent = true,          desc = "Align [a]round" },
      { "<leader>a,", "vapga*,", remap = true, silent = true, desc = "Align paragraph on comma" },
      { "<leader>a,", "ga*,", mode = "x", remap = true, silent = true, desc = "Align selection on comma" },
      { "<leader>a<space>", "vapga*<space>", remap = true, silent = true, desc = "Align paragraph on space" },
      { "<leader>a<space>", "ga*<space>", mode = "x", remap = true, silent = true, desc = "Align selection on space" },
    },
  },
  "mbbill/undotree",
  {
    "tpope/vim-fugitive",
    lazy = false,
    keys = {
      { "gst",         ":vertical :G<CR>",     silent = true, desc = "Open [G]it [ST]atus" },
      { "<leader>gb",  ":G blame<CR>",         silent = true, desc = "Open [G]it [B]lame" },
      { "<leader>gll", ":vertical :G log<CR>", silent = true, desc = "Open [G]it [LL]og" },
      {
        "<leader>glf",
        ":vertical :G log --name-only<CR>",
        silent = true,
        desc = "Open [G]it [L]og show [F]iles",
      },
      {
        "<leader>glm",
        ":vertical :G log --author='Michael Gaffney'<CR>",
        silent = true,
        desc = "Open [G]it [L]og [M]e",
      },
      {
        "<leader>glt",
        ":vertical :G log --author='Messier'<CR>",
        silent = true,
        desc = "Open [G]it [L]og [T]im",
      },
    },
  },
  {
    "lifepillar/pgsql.vim",
    config = function()
      vim.g.sql_type_default = "pgsql"
    end,
  },
  "tmux-plugins/vim-tmux",
  {
    "christoomey/vim-tmux-navigator",
    cond = function() return (vim.env.TMUX or "") ~= "" end,
    event = "VimEnter",
    config = function()
      vim.cmd([[
if exists('$TMUX')
	nnoremap <silent> <BS> :TmuxNavigateLeft<cr>
	let g:tmuxline_separators = {
		\ 'left' : '',
		\ 'left_alt': '',
		\ 'right' : '',
		\ 'right_alt' : '',
		\ 'space' : ' '}
	let g:tmuxline_preset = {
		\ 'a': ['#S'],
		\ 'b': '#W',
		\ 'c': ['#{pane_current_command}'],
		\ 'cwin': ['#I', '#W'],
		\ 'win': ['#I', '#W'],
		\ 'x': '#{cursor_y}: #{cursor_x}',
		\ 'y': [ '%l:%M', '%a %b %e'],
		\ 'z': '#h'}
endif
]])
    end,
  },

  { -- Fuzzy Finder (files, lsp, etc)
    "nvim-telescope/telescope.nvim",
    event = "VimEnter",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { -- If encountering errors, see telescope-fzf-native README for installation instructions
        "nvim-telescope/telescope-fzf-native.nvim",

        -- `build` is used to run some command when the plugin is installed/updated.
        -- This is only run then, not every time Neovim starts up.
        build = "make",

        -- `cond` is a condition used to determine whether this plugin should be
        -- installed and loaded.
        cond = function()
          return vim.fn.executable("make") == 1
        end,
      },
      { "nvim-telescope/telescope-ui-select.nvim" },

      -- Useful for getting pretty icons, but requires a Nerd Font.
      { "nvim-tree/nvim-web-devicons",            enabled = vim.g.have_nerd_font },
    },
    config = function()
      -- Telescope is a fuzzy finder that comes with a lot of different things that
      -- it can fuzzy find! It's more than just a "file finder", it can search
      -- many different aspects of Neovim, your workspace, LSP, and more!
      --
      -- The easiest way to use Telescope, is to start by doing something like:
      --  :Telescope help_tags
      --
      -- After running this command, a window will open up and you're able to
      -- type in the prompt window. You'll see a list of `help_tags` options and
      -- a corresponding preview of the help.
      --
      -- Two important keymaps to use while in Telescope are:
      --  - Insert mode: <c-/>
      --  - Normal mode: ?
      --
      -- This opens a window that shows you all of the keymaps for the current
      -- Telescope picker. This is really useful to discover what Telescope can
      -- do as well as how to actually do it!

      -- [[ Configure Telescope ]]
      -- See `:help telescope` and `:help telescope.setup()`
      require("telescope").setup({
        -- You can put your default mappings / updates / etc. in here
        --  All the info you're looking for is in `:help telescope.setup()`
        --
        -- defaults = {
        --   mappings = {
        --     i = { ['<c-enter>'] = 'to_fuzzy_refine' },
        --   },
        -- },
        -- pickers = {}
        extensions = {
          ["ui-select"] = {
            require("telescope.themes").get_dropdown(),
          },
        },
      })

      -- Disable built-in autocomplete in Telescope prompt buffers
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "TelescopePrompt",
        callback = function()
          vim.opt_local.autocomplete = false
        end,
      })

      -- Enable Telescope extensions if they are installed
      pcall(require("telescope").load_extension, "fzf")
      pcall(require("telescope").load_extension, "ui-select")

      -- See `:help telescope.builtin`
      local builtin = require("telescope.builtin")
      vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "[F]ind [H]elp" })
      vim.keymap.set("n", "<leader>fm", builtin.keymaps, { desc = "[F]ind key[M]aps" })
      vim.keymap.set("n", "<leader>fc", builtin.commands, { desc = "[F]ind [C]ommands" })
      vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "[F]ind [B]uffers" })
      vim.keymap.set("n", "<leader>f:", builtin.command_history, { desc = "[F]ind [:]history" })
      vim.keymap.set("n", "<leader>f/", builtin.search_history, { desc = "[F]ind [/]history" })

      vim.keymap.set("n", "<leader>fgf", builtin.git_files, { desc = "[F]ind [G]it [F]iles" })
      vim.keymap.set("n", "<leader>sgc", builtin.git_commits, { desc = "[F]ind [G]it [C]ommits" })
      vim.keymap.set("n", "<leader>sgb", builtin.git_bcommits, { desc = "[F]ind [G]it [B]commits" })

      -- Replacements for the retired fzf.vim mappings
      vim.keymap.set("n", "<leader>fH", builtin.oldfiles, { desc = "[F]ind [H]istory" })
      vim.keymap.set("n", "<leader>fgc", builtin.git_commits, { desc = "[F]ind [G]it [C]ommits" })
      vim.keymap.set("n", "<leader>fgb", builtin.git_bcommits, { desc = "[F]ind [G]it [B]uffer commits" })

      --  See `:help telescope.builtin.live_grep()` for information about particular keys
      vim.keymap.set("n", "<leader>fl", function()
        builtin.live_grep({
          grep_open_files = true,
          prompt_title = "find string in open buffers",
        })
      end, { desc = "[f]ind [l]ines in open buffers" })

      vim.keymap.set("n", "<leader>ff", function()
        builtin.find_files({
          find_command = { "rg", "--files", "--hidden", "--no-ignore", "--glob", "!.git/" },
        })
      end, { desc = "[F]ind [F]iles" })

      vim.keymap.set("n", "<leader>sw", builtin.grep_string, { desc = "[S]earch current [W]ord" })
      vim.keymap.set("n", "<leader>ss", builtin.builtin, { desc = "[S]earch [S]elect Telescope" })
      vim.keymap.set("n", "<leader>sd", builtin.diagnostics, { desc = "[S]earch [D]iagnostics" })
      vim.keymap.set("n", "<leader>sr", builtin.resume, { desc = "[S]earch [R]esume" })
      vim.keymap.set("n", "<leader>s.", builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })

      -- vim.keymap.set("n", "<leader>sv", builtin.buffers,       { desc = "[ ] Find existing buffers" })

      -- Slightly advanced example of overriding default behavior and theme
      vim.keymap.set("n", "<leader>sb", function()
        -- You can pass additional configuration to Telescope to change the theme, layout, etc.
        builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
          winblend = 10,
          previewer = false,
        }))
      end, { desc = "[S]earch [B] Fuzzily search in current buffer" })

      -- It's also possible to pass additional configuration options.
      --  See `:help telescope.builtin.live_grep()` for information about particular keys
      vim.keymap.set("n", "<leader>s/", function()
        builtin.live_grep({
          grep_open_files = true,
          prompt_title = "Live Grep in Open Files",
        })
      end, { desc = "[S]earch [/] in Open Files" })

      -- Shortcut for searching your Neovim configuration files
      vim.keymap.set("n", "<leader>sN", function()
        builtin.find_files({ cwd = vim.fn.stdpath("config") })
      end, { desc = "[S]earch [N]eovim files" })

      -- Per-repo notes search (notes/ symlinks into the Obsidian vault).
      local function notes_dir()
        local d = vim.fn.getcwd() .. "/notes"
        if vim.fn.isdirectory(d) == 0 then
          vim.notify("No notes/ symlink in this repo", vim.log.levels.WARN)
          return nil
        end
        return d
      end

      vim.keymap.set("n", "<leader>sn", function() -- grep this repo's notes
        local d = notes_dir()
        if not d then
          return
        end
        builtin.live_grep({
          cwd = d,
          prompt_title = "Grep notes",
          additional_args = { "--follow", "--no-ignore" },
        })
      end, { desc = "[S]earch [N]otes (grep)" })

      vim.keymap.set("n", "<leader>fn", function() -- find this repo's note files
        local d = notes_dir()
        if not d then
          return
        end
        builtin.find_files({
          cwd = d,
          prompt_title = "Find notes",
          follow = true,
          no_ignore = true,
          hidden = true,
        })
      end, { desc = "[F]ind [N]otes" })
    end,
  },
  -- LSP Plugins
  {
    -- `lazydev` configures Lua LSP for your Neovim config, runtime and plugins
    -- used for completion, annotations and signatures of Neovim apis
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        -- Load luvit types when the `vim.uv` word is found
        { path = "luvit-meta/library", words = { "vim%.uv" } },
      },
    },
  },
  { "Bilal2453/luvit-meta",   lazy = true },
  {
    -- Main LSP Configuration
    "neovim/nvim-lspconfig",
    dependencies = {
      -- Automatically install LSPs and related tools to stdpath for Neovim
      -- Mason must be loaded before its dependents so we need to set it up here.
      -- NOTE: `opts = {}` is the same as calling `require('mason').setup({})`
      { 'mason-org/mason.nvim', opts = {} },
      "mason-org/mason-lspconfig.nvim",
      "WhoIsSethDaniel/mason-tool-installer.nvim",

      -- Useful status updates for LSP.
      { "j-hui/fidget.nvim",    opts = {} },
    },
    config = function()
      -- Brief aside: **What is LSP?**
      --
      -- LSP is an initialism you've probably heard, but might not understand what it is.
      --
      -- LSP stands for Language Server Protocol. It's a protocol that helps editors
      -- and language tooling communicate in a standardized fashion.
      --
      -- In general, you have a "server" which is some tool built to understand a particular
      -- language (such as `gopls`, `lua_ls`, `rust_analyzer`, etc.). These Language Servers
      -- (sometimes called LSP servers, but that's kind of like ATM Machine) are standalone
      -- processes that communicate with some "client" - in this case, Neovim!
      --
      -- LSP provides Neovim with features like:
      --  - Go to definition
      --  - Find references
      --  - Autocompletion
      --  - Symbol Search
      --  - and more!
      --
      -- Thus, Language Servers are external tools that must be installed separately from
      -- Neovim. This is where `mason` and related plugins come into play.
      --
      -- If you're wondering about lsp vs treesitter, you can check out the wonderfully
      -- and elegantly composed help section, `:help lsp-vs-treesitter`

      --  This function gets run when an LSP attaches to a particular buffer.
      --    That is to say, every time a new file is opened that is associated with
      --    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
      --    function will be executed to configure the current buffer
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("kickstart-lsp-attach", { clear = true }),
        callback = function(event)
          -- NOTE: Remember that Lua is a real programming language, and as such it is possible
          -- to define small helper and utility functions so you don't have to repeat yourself.
          --
          -- In this case, we create a function that lets us more easily define mappings specific
          -- for LSP related items. It sets the mode, buffer and description for us each time.
          local map = function(keys, func, desc, mode)
            mode = mode or "n"
            vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
          end

          -- Rename the variable under your cursor.
          --  Most Language Servers support renaming across files, etc.
          -- map('grn', vim.lsp.buf.rename, '[R]e[n]ame')

          -- Execute a code action, usually your cursor needs to be on top of an error
          -- or a suggestion from your LSP for this to activate.
          -- map('gra', vim.lsp.buf.code_action, '[G]oto Code [A]ction', { 'n', 'x' })

          -- Find references for the word under your cursor.
          -- map("grr", require("telescope.builtin").lsp_references, "[G]oto [R]eferences")

          -- Jump to the implementation of the word under your cursor.
          --  Useful when your language has ways of declaring types without an actual implementation.
          -- map("gri", require("telescope.builtin").lsp_implementations, "[G]oto [I]mplementation")

          -- Jump to the definition of the word under your cursor.
          --  This is where a variable was first declared, or where a function is defined, etc.
          --  To jump back, press <C-t>.
          map("grd", require("telescope.builtin").lsp_definitions, "[G]oto [D]efinition")

          -- WARN: This is not Goto Definition, this is Goto Declaration.
          --  For example, in C this would take you to the header.
          map('grD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')

          -- Fuzzy find all the symbols in your current document.
          --  Symbols are things like variables, functions, types, etc.
          -- map('gO', require('telescope.builtin').lsp_document_symbols, 'Open Document Symbols')

          -- Fuzzy find all the symbols in your current workspace.
          --  Similar to document symbols, except searches over your entire project.
          map('gW', require('telescope.builtin').lsp_dynamic_workspace_symbols, 'Open Workspace Symbols')

          -- Jump to the type of the word under your cursor.
          --  Useful when you're not sure what type a variable is and you want to see
          --  the definition of its *type*, not where it was *defined*.
          -- map('grt', require('telescope.builtin').lsp_type_definitions, '[G]oto [T]ype Definition')

          -- Find callers for the word under your cursor.
          -- map("grc", function()
          --     require("telescope.builtin").lsp_incoming_calls(
          --       { fname_width = 30 }
          --     )
          --   end,
          --   "[r]eveal [c]allers")

          map('grc', vim.lsp.buf.incoming_calls, '[r]eveal [c]allers')
          map('grC', vim.lsp.buf.outgoing_calls, '[r]eveal [C]allees')

          -- The following two autocommands are used to highlight references of the
          -- word under your cursor when your cursor rests there for a little while.
          --    See `:help CursorHold` for information about when this is executed
          --
          -- When you move your cursor, the highlights will be cleared (the second autocommand).
          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
            local highlight_augroup =
                vim.api.nvim_create_augroup("kickstart-lsp-highlight", { clear = false })
            vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.document_highlight,
            })

            vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.clear_references,
            })

            vim.api.nvim_create_autocmd("LspDetach", {
              group = vim.api.nvim_create_augroup("kickstart-lsp-detach", { clear = true }),
              callback = function(event2)
                vim.lsp.buf.clear_references()
                vim.api.nvim_clear_autocmds({ group = "kickstart-lsp-highlight", buffer = event2.buf })
              end,
            })
          end

          -- The following code creates a keymap to toggle inlay hints in your
          -- code, if the language server you are using supports them
          --
          -- This may be unwanted, since they displace some of your code
          if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
            map("<leader>th", function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
            end, "[T]oggle Inlay [H]ints")
          end
        end,
      })

      -- Diagnostic Config
      -- See :help vim.diagnostic.Opts
      vim.diagnostic.config {
        severity_sort = true,
        float = { border = 'rounded', source = true },
        underline = { severity = vim.diagnostic.severity.ERROR },
        signs = vim.g.have_nerd_font and {
          text = {
            [vim.diagnostic.severity.ERROR] = '󰅚 ',
            [vim.diagnostic.severity.WARN] = '󰀪 ',
            [vim.diagnostic.severity.INFO] = '󰋽 ',
            [vim.diagnostic.severity.HINT] = '󰌶 ',
          },
        } or {},
        virtual_text = {
          source = 'if_many',
          spacing = 2,
          format = function(diagnostic)
            local diagnostic_message = {
              [vim.diagnostic.severity.ERROR] = diagnostic.message,
              [vim.diagnostic.severity.WARN] = diagnostic.message,
              [vim.diagnostic.severity.INFO] = diagnostic.message,
              [vim.diagnostic.severity.HINT] = diagnostic.message,
            }
            return diagnostic_message[diagnostic.severity]
          end,
        },
      }

      -- LSP servers and clients are able to communicate to each other what features they support.
      --  By default, Neovim doesn't support everything that is in the LSP specification.
      --  When you add blink.cmp, luasnip, etc. Neovim now has *more* capabilities.
      --  So, we create new capabilities with blink.cmp, and then broadcast that to the servers.
      local capabilities = vim.lsp.protocol.make_client_capabilities()

      -- Enable the following language servers
      --  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
      --
      --  Add any additional override configuration in the following tables. Available keys are:
      --  - cmd (table): Override the default command used to start the server
      --  - filetypes (table): Override the default list of associated filetypes for the server
      --  - capabilities (table): Override fields in capabilities. Can be used to disable certain LSP features.
      --  - settings (table): Override the default settings passed when initializing the server.
      --        For example, to see the options for `lua_ls`, you could go to: https://luals.github.io/wiki/settings/
      local servers = {
        -- clangd = {},
        gopls = {
          settings = {
            gopls = {
              gofumpt = true,
              codelenses = {
                gc_details = false,
                generate = true,
                regenerate_cgo = true,
                run_govulncheck = true,
                test = true,
                tidy = true,
                upgrade_dependency = true,
                vendor = true,
              },
              hints = {
                assignVariableTypes = true,
                compositeLiteralFields = true,
                compositeLiteralTypes = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
              },
              analyses = {
                nilness = true,
                unusedparams = true,
                unusedwrite = true,
                useany = true,
                unusedvariable = true,
              },
              usePlaceholders = true,
              completeUnimported = true,
              staticcheck = true,
              directoryFilters = { "-.git", "-.vscode", "-.idea", "-.vscode-test", "-node_modules" },
              semanticTokens = false,
            },
          },
        },


        -- pyright = {},
        -- rust_analyzer = {},
        -- ... etc. See `:help lspconfig-all` for a list of all the pre-configured LSPs
        --
        -- Some languages (like typescript) have entire language plugins that can be useful:
        --    https://github.com/pmizio/typescript-tools.nvim
        --
        -- But for many setups, the LSP (`ts_ls`) will work just fine
        ts_ls = {},

        vimls = {},

        lua_ls = {
          -- cmd = { ... },
          -- filetypes = { ... },
          -- capabilities = {},
          settings = {
            Lua = {
              completion = {
                callSnippet = "Replace",
              },
              -- You can toggle below to ignore Lua_LS's noisy `missing-fields` warnings
              diagnostics = { disable = { 'missing-fields' } },
            },
          },
        },
      }

      -- Ensure the servers and tools above are installed
      -- To check the current status of installed tools and/or manually install
      -- other tools, you can run
      --    :Mason
      --
      --  You can press `g?` for help in this menu.
      --
      -- `mason` had to be setup earlier: to configure its options see the
      -- `dependencies` table for `nvim-lspconfig` above.
      --
      -- You can add other tools here that you want Mason to install
      -- for you, so that they are available from within Neovim.
      local ensure_installed = vim.tbl_keys(servers or {})
      vim.list_extend(ensure_installed, {
        "stylua", -- Used to format Lua code
      })
      require("mason-tool-installer").setup({ ensure_installed = ensure_installed })

      -- Register the server configurations above with the native LSP
      -- client (extends the defaults nvim-lspconfig ships in lsp/).
      -- mason-lspconfig v2 then runs vim.lsp.enable() for every
      -- installed server (automatic_enable, on by default); its old
      -- `handlers` option is gone, so settings registered any other
      -- way are silently ignored.
      for server_name, config in pairs(servers) do
        config.capabilities = vim.tbl_deep_extend("force", {}, capabilities, config.capabilities or {})
        vim.lsp.config(server_name, config)
      end

      require("mason-lspconfig").setup({
        ensure_installed = {}, -- explicitly set to an empty table (Kickstart populates installs via mason-tool-installer)
      })
    end,
  },

  {
    "mgaffney/selenized.nvim",
    priority = 1000,
    init = function()
      vim.cmd.colorscheme("selenized")
    end,
  },
  { "catppuccin/nvim", name = "catppuccin", priority = 1000 },

  -- Highlight todo, notes, etc in comments
  {
    "folke/todo-comments.nvim",
    event = "VimEnter",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = { signs = true },
  },

  { -- Highlight, edit, and navigate code
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    branch = "main",
    build = ":TSUpdate",
    dependencies = { "nvim-treesitter/nvim-treesitter-textobjects" },
    -- main = "nvim-treesitter.configs", -- Sets main module to use for opts
    -- [[ Configure Treesitter ]] See `:help nvim-treesitter`
    opts = {
      auto_install = true,
    },
    config = function(_, opts)
      require("nvim-treesitter").setup(opts)
      require("nvim-treesitter-textobjects").setup({
        select = { lookahead = true },
        move = { set_jumps = true },
      })

      local select = require("nvim-treesitter-textobjects.select")
      local move   = require("nvim-treesitter-textobjects.move")
      local swap   = require("nvim-treesitter-textobjects.swap")

      -- select
      local sel_maps = {
        ["af"] = "@function.outer", ["if"] = "@function.inner",
        ["ac"] = "@class.outer",    ["ic"] = "@class.inner",
        ["aa"] = "@parameter.outer", ["ia"] = "@parameter.inner",
      }
      for lhs, query in pairs(sel_maps) do
        vim.keymap.set({ "x", "o" }, lhs, function()
          select.select_textobject(query, "textobjects")
        end, { desc = "TS: " .. query })
      end

      -- move
      local function mk(fn, queries)
        return function() fn(queries, "textobjects") end
      end
      vim.keymap.set("n", "]m",  mk(move.goto_next_start,    "@function.outer"), { desc = "Next function start" })
      vim.keymap.set("n", "]]",  mk(move.goto_next_start,    "@class.outer"),    { desc = "Next class start" })
      vim.keymap.set("n", "]a",  mk(move.goto_next_start,    "@parameter.inner"),{ desc = "Next parameter" })
      vim.keymap.set("n", "]M",  mk(move.goto_next_end,      "@function.outer"), { desc = "Next function end" })
      vim.keymap.set("n", "][",  mk(move.goto_next_end,      "@class.outer"),    { desc = "Next class end" })
      vim.keymap.set("n", "[m",  mk(move.goto_previous_start,"@function.outer"), { desc = "Prev function start" })
      vim.keymap.set("n", "[[",  mk(move.goto_previous_start,"@class.outer"),    { desc = "Prev class start" })
      vim.keymap.set("n", "[a",  mk(move.goto_previous_start,"@parameter.inner"),{ desc = "Prev parameter" })
      vim.keymap.set("n", "[M",  mk(move.goto_previous_end,  "@function.outer"), { desc = "Prev function end" })
      vim.keymap.set("n", "[]",  mk(move.goto_previous_end,  "@class.outer"),    { desc = "Prev class end" })

      -- swap
      vim.keymap.set("n", "<leader>xp", function() swap.swap_next("@parameter.inner",    "textobjects") end, { desc = "Swap next parameter" })
      vim.keymap.set("n", "<leader>xP", function() swap.swap_previous("@parameter.inner","textobjects") end, { desc = "Swap prev parameter" })
    end,
    init = function()
      local ensureInstalled = {
        'awk', 'bash', 'c', 'comment', 'cpp', 'css', 'csv', 'diff', 'dockerfile', 'dot',
        'dtd', 'ebnf', 'editorconfig', 'fish', 'fsh', 'func', 'git_config', 'git_rebase', 'gitattributes', 'gitcommit',
        'gitignore', 'gnuplot', 'go', 'goctl', 'godot_resource', 'gomod', 'gosum', 'gotmpl', 'gowork', 'hcl',
        'html', 'http', 'idl', 'ini', 'java', 'javadoc', 'javascript', 'jq', 'jsdoc', 'json',
        'json5', 'lua', 'luadoc', 'make', 'markdown', 'markdown_inline', 'mermaid', 'passwd', 'pem',
        'perl', 'printf', 'properties', 'proto', 'python', 'query', 'readline', 'regex', 'requirements', 'rst', 'ruby',
        'rust', 'scala', 'scheme', 'scss', 'slang', 'soql', 'sparql', 'sql', 'squirrel', 'ssh_config',
        'strace', 'styled', 'swift', 'tablegen', 'tcl', 'teal', 'templ', 'terraform', 'textproto', 'thrift',
        'tiger', 'todotxt', 'toml', 'tsv', 'twig', 'typescript', 'typespec', 'typoscript', 'typst',
        'udev', 'ungrammar', 'usd', 'vhdl', 'vim', 'vimdoc', 'vue', 'xml', 'xresources', 'yaml',
        'zig', 'ziggy', 'ziggy_schema',
      }
      local alreadyInstalled = require('nvim-treesitter.config').get_installed()
      local parsersToInstall = vim.iter(ensureInstalled)
          :filter(function(parser)
            return not vim.tbl_contains(alreadyInstalled, parser)
          end)
          :totable()
      require('nvim-treesitter').install(parsersToInstall)
      -- Map fenced-code-block language aliases to installed parsers so
      -- treesitter injection highlights them (replaces the regex-syntax
      -- g:markdown_fenced_languages, which vim.treesitter.start disables):
      --   ```protobuf -> proto, ```zsh -> bash
      vim.treesitter.language.register('proto', 'protobuf')
      vim.treesitter.language.register('bash', 'zsh')
      vim.api.nvim_create_autocmd('FileType', {
        callback = function()
          -- Enable treesitter highlighting and disable regex syntax
          pcall(vim.treesitter.start)
          -- Enable treesitter-based indentation
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
    -- There are additional nvim-treesitter modules that you can use to interact
    -- with nvim-treesitter. You should go explore a few and see what interests you:
    --
    --    - Incremental selection: Included, see `:help nvim-treesitter-incremental-selection-mod`
    --    - Show your current context: https://github.com/nvim-treesitter/nvim-treesitter-context
    --    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects
  },
  -- {
  --   "hedyhli/outline.nvim",
  --   config = function()
  --     -- Example mapping to toggle outline
  --     vim.keymap.set("n", "<leader>o", "<cmd>Outline<CR>",
  --       { desc = "Toggle Outline" })
  --
  --     require("outline").setup {
  --       -- Your setup opts here (leave empty to use defaults)
  --     }
  --   end,
  -- },
  "aklt/plantuml-syntax",
  "chrisbra/csv.vim",
  "darfink/vim-plist",
  "guns/xterm-color-table.vim",
  "hashivim/vim-terraform",
  "kshenoy/vim-signature",
  "majutsushi/tagbar",
  "tomswartz07/vim-pg-explain-syntax",
  "unblevable/quick-scope",
  "vim-scripts/camelcasemotion",
  {
    "dlyongemallo/diffview-plus.nvim",
    version = "*",
  },
  {
    'rickhowe/diffchar.vim',
    config = function()
      -- Use bold/underline on adjacent chars instead of virtual blank columns.
      vim.g.DiffDelPosVisible = 1

      -- Disable diffchar default keymaps.
      -- See: https://github.com/rickhowe/diffchar.vim/issues/21
      vim.cmd([[
        nmap <leader>g <Nop>
        nmap <leader>p <Nop>
      ]])
    end,
  },
  {
    "ntpeters/vim-better-whitespace",
    config = function()
      vim.cmd([[

highlight ExtraWhitespace ctermbg=DarkBlue
let g:better_whitespace_filetypes_blacklist=['diff', 'git', 'gitcommit', 'unite', 'qf', 'help', 'proto', 'markdown', 'fugitive', 'html']
let g:strip_whitespace_confirm = 0
let g:strip_only_modified_lines = 1
let g:strip_whitespace_on_save = 1

]])
    end,
  },
  {
    "mhinz/vim-grepper",
    config = function()
      vim.cmd([[

let g:grepper = {}
let g:grepper.tools = ['rg', 'git', 'grep', 'ag']
nnoremap <Leader>* :Grepper -cword -noprompt<CR>
nnoremap <Leader>rg :Grepper -tool rg -grepprg rg -H --no-heading --vimgrep --sort path<CR>
nnoremap <Leader>vg :Grepper -tool rg -grepprg rg -H --no-heading --vimgrep --sort path -g '!vendor' -g '!website' -g '!ui'<CR>
set grepprg=internal

]])
    end,
  },

  {
    "ray-x/go.nvim",
    branch = "master",
    dependencies = { -- optional packages
      "ray-x/guihua.lua",
      "neovim/nvim-lspconfig",
      -- "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("go").setup({
        lsp_inlay_hints = { enable = false }, -- off by default; <leader>th toggles them
      })
      local format_sync_grp = vim.api.nvim_create_augroup("GoFormat", {})
      vim.api.nvim_create_autocmd("BufWritePre", {
        pattern = "*.go",
        group = format_sync_grp,
        callback = function()
          local bufnr = vim.api.nvim_get_current_buf()
          -- 1. Organize imports synchronously (adds missing, removes unused)
          --    via gopls's source.organizeImports code action. Use each
          --    client's own offset_encoding rather than a hardcoded value.
          for _, client in ipairs(vim.lsp.get_clients({ bufnr = bufnr, name = "gopls" })) do
            local range = vim.lsp.util.make_range_params(0, client.offset_encoding)
            local params = {
              textDocument = range.textDocument,
              range = range.range,
              context = { only = { "source.organizeImports" }, diagnostics = {} },
            }
            local result = client:request_sync("textDocument/codeAction", params, 1000, bufnr)
            for _, action in pairs((result or {}).result or {}) do
              if action.edit then
                vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
              end
            end
          end
          -- 2. Format with gopls (gofumpt = true) synchronously.
          --    Runs before the write completes, so a single :w suffices.
          vim.lsp.buf.format({ async = false, name = "gopls" })
        end,
      })
    end,
    event = { "CmdlineEnter" },
    ft = { "go", "gomod" },
    build = ':lua require("go.install").update_all_sync()', -- if you need to install/update all binaries
  },
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
      -- your configuration comes here
      -- or leave it empty to use the default settings
      -- refer to the configuration section below
      bigfile = { enabled = false },
      dashboard = { enabled = false },
      explorer = { enabled = false },
      indent = { enabled = false },
      input = { enabled = true },
      picker = { enabled = true },
      notifier = { enabled = false },
      quickfile = { enabled = false },
      scope = { enabled = false },
      scroll = { enabled = false },
      statuscolumn = { enabled = false },
      words = { enabled = false },
    },
  },
  {
    "nickjvandyke/opencode.nvim",
    -- Defaults to "main", supporting OpenCode v2.
    -- Uncomment to pull the latest stable release, supporting OpenCode v1.
    -- version = "*",
    config = function()
      ---@type opencode.Opts
      vim.g.opencode_opts = {
        -- Your configuration, if any; goto definition on the type for details
      }

      -- Recommended/example keymaps
      vim.keymap.set({ "n", "x" }, "<C-a>",   function() require("opencode").ask("@this: ") end,                    { desc = "Ask OpenCode…" })
      vim.keymap.set({ "n", "x" }, "<C-x>",   function() require("opencode").select() end,                          { desc = "Select OpenCode…" })
      vim.keymap.set({ "n", "x" }, "go",      function() return require("opencode").operator("@this") end,         { desc = "Send range to OpenCode", expr = true })
      vim.keymap.set({ "n" },      "goo",     function() return require("opencode").operator("@this") .. "_" end,  { desc = "Send line to OpenCode", expr = true })
    end,
  },
  { -- Statusline (uses the selenized theme shipped in selenized.nvim)
    "nvim-lualine/lualine.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      options = {
        theme = "selenized",
        section_separators = { left = "\u{e0b0}", right = "\u{e0b2}" },
        component_separators = { left = "\u{e0b1}", right = "\u{e0b3}" },
      },
      sections = {
        lualine_b = {
          { "branch", icon = "\u{e0a0}" },
          "diff",
          "diagnostics",
        },
        lualine_c = {
          { "filename", path = 1 },
        },
        lualine_x = {
          function()
            return vim.fn.ObsessionStatus("\u{f130}", "")
          end,
          "encoding",
          "fileformat",
          "filetype",
        },
        lualine_z = {
          {
            -- Show the currently connected server and its status
          function()
            return require("opencode").statusline()
          end,
          },
        },
      },
    },
  },
  -- The following comments only work if you have downloaded the kickstart repo, not just copy pasted the
  -- init.lua. If you want these files, they are in the repository, so you can just download them and
  -- place them in the correct locations.

  -- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
  --
  --  Here are some example plugins that I've included in the Kickstart repository.
  --  Uncomment any of the lines below to enable them (you will need to restart nvim).
  --
  -- require 'kickstart.plugins.debug',
  -- require 'kickstart.plugins.indent_line',
  -- require 'kickstart.plugins.lint',
  -- require 'kickstart.plugins.autopairs',
  require("kickstart.plugins.neo-tree"),
  require("kickstart.plugins.gitsigns"), -- adds gitsigns recommend keymaps

  -- NOTE: The import below can automatically add your own plugins, configuration, etc from `lua/custom/plugins/*.lua`
  --    This is the easiest way to modularize your config.
  --
  --  Uncomment the following line and add your plugins to `lua/custom/plugins/*.lua` to get going.
  { import = 'custom.plugins' },
  --
  -- For additional information with loading, sourcing and examples see `:help lazy.nvim-🔌-plugin-spec`
  -- Or use telescope!
  -- In normal mode type `<space>sh` then write `lazy.nvim-plugin`
  -- you can continue same window with `<space>sr` which resumes last telescope search
}, {
  -- Plugins marked dev = true load from this path instead of GitHub
  dev = {
    path = "~/sandbox/color",
    fallback = true, -- use the GitHub copy if the local dir is missing
  },
  rocks = {
    enabled = false,
    root = vim.fn.stdpath("data") .. "/lazy-rocks",
    server = "https://nvim-neorocks.github.io/rocks-binaries/",
    -- use hererocks to install luarocks?
    -- set to `nil` to use hererocks when luarocks is not found
    -- set to `true` to always use hererocks
    -- set to `false` to always use luarocks
    hererocks = false,
  },
  ui = {
    -- If you are using a Nerd Font: set icons to an empty table which will use the
    -- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
    icons = vim.g.have_nerd_font and {} or {
      cmd = "⌘",
      config = "🛠",
      event = "📅",
      ft = "📂",
      init = "⚙",
      keys = "🗝",
      plugin = "🔌",
      runtime = "💻",
      require = "🌙",
      source = "📄",
      start = "🚀",
      task = "📌",
      lazy = "💤 ",
    },
  },
})

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
