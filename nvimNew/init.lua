vim.o.autoread = true
vim.o.undofile = true
vim.o.relativenumber = true
vim.o.number = true

-- indent, tabs
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.autoindent = true
vim.o.expandtab = true

-- misc
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = "no"
vim.o.incsearch = true
vim.o.updatetime = 300
vim.o.winborder = "rounded"
vim.o.cursorcolumn = false
vim.o.signcolumn = "yes"
-- windows
vim.o.splitbelow = true
vim.o.splitright = true

vim.g.mapleader = " "

vim.pack.add({
    {src = "https://github.com/echasnovski/mini.nvim"},
    {src = "https://github.com/neovim/nvim-lspconfig"},
    {src = "https://github.com/rafamadriz/friendly-snippets"},
    {src = "https://github.com/Saghen/blink.cmp"},
    {src = "https://github.com/nvim-treesitter/nvim-treesitter"},
})
vim.cmd(":hi statusline guibg=NONE")

-- mini config
require("mini.tabline").setup()
require("mini.sessions").setup()
require("mini.starter").setup({
    evaluate_single = true,
    header = table.concat({
"                                    ==    ", 
"                                  ====    ", 
"                                 =+=+=+   ", 
"                                 ==+ ==+  ", 
"                                ====+==+  ", 
"                     ===        +=+=+===  ", 
"               ===== ---- =:::   =======  ", 
"            ======= =---===-::::  =====   ", 
"          ==================----   +==    ", 
"         =========== ===== -------------- ", 
"       ======== -------------------       ", 
"      ======= ------- -----------=        ", 
"     ======---------------- --------      ", 
"    =====------------- ------------       ", 
"   ==== ---------------------------       ", 
"   ===----------------- ----------        ", 
"   ==----------------------------         ", 
"   =-------------------- -------          ", 
"    --------------------------            ", 
"    =-------------------- --              ", 
"      -------------------                 ", 
"         ------------                     ", 
  }, "\n"),
    items = {
      require("mini.starter").sections.builtin_actions(),
      require("mini.starter").sections.recent_files(10, false),
      require("mini.starter").sections.recent_files(10, true),
      -- Use this if you set up 'mini.sessions'
      require("mini.starter").sections.sessions(5, true)
    },
    content_hooks = {
      require("mini.starter").gen_hook.adding_bullet(),
      require("mini.starter").gen_hook.indexing('all', { 'Builtin actions' }),
      require("mini.starter").gen_hook.aligning('center', 'center'),
    },
  })
require("mini.icons").setup()
require("mini.statusline").setup()
require("mini.pairs").setup()
require("mini.move").setup()
require("mini.surround").setup()
require("mini.pick").setup()
require("mini.files").setup()
require("mini.jump").setup()
require("mini.jump2d").setup()
require("mini.extra").setup()
require("mini.ai").setup()

-- treesitter
require'nvim-treesitter'.install { 'rust',  'zig', 'toml', 'hyprlang', 'python', 'qmljs', 'lua', 'zsh', 'go','javascript', 'css', 'typescript', 'cmake', 'cpp', 'typst' }

vim.filetype.add({
  pattern = { [".*/mango/.*%.conf"] = "hyprlang" },
})

-- keybinds
vim.keymap.set("n", "<leader>ff", ":Pick files<CR>")
vim.keymap.set("n", "<leader>fm", ":lua MiniFiles.open()<CR>")
vim.keymap.set("n", "<leader>c", ":lua MiniPick.start({ source = { items = vim.fn.readdir('/home/krabs/.config/nvim') } })<CR>")
vim.keymap.set("n", "<leader>p", ":lua MiniFiles.open('/home/krabs/.local/share/nvim/site/pack/core/opt')<CR>")
vim.keymap.set("n", "<leader>b", ":Pick buffers<CR>")
vim.keymap.set("n", "<leader>rg", ":Pick grep_live<CR>")
vim.keymap.set("v", "<leader>y", '"+y')
vim.keymap.set("n", "<leader>yy", '"+Y')

vim.ui.select = require("mini.pick").ui_select

-- lsp config
vim.lsp.config('lua_ls', {on_init = function(client)
if client.workspace_folders then
    local path = client.workspace_folders[1].name
    if
        path ~= vim.fn.stdpath('config')
        and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc'))
        then
            return
        end
    end
client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
        runtime = {
            -- Tell the language server which version of Lua you're using (most
            -- likely LuaJIT in the case of Neovim)
            version = 'LuaJIT',
            -- Tell the language server how to find Lua modules same way as Neovim
            -- (see `:h lua-module-load`)
            path = {
                'lua/?.lua',
                'lua/?/init.lua',
            },
        },
        -- Make the server aware of Neovim runtime files
        workspace = {
            checkThirdParty = false,
            library = {
                vim.env.VIMRUNTIME
                -- Depending on the usage, you might want to add additional paths
                -- here.
                -- '${3rd}/luv/library'
                -- '${3rd}/busted/library'
            }
            -- Or pull in all of 'runtimepath'.
            -- NOTE: this is a lot slower and will cause issues when working on
            -- your own configuration.
            -- See https://github.com/neovim/nvim-lspconfig/issues/3189
            -- library = {
                --   vim.api.nvim_get_runtime_file('', true),
                -- }
            }
        })
    end,
    capabilities = require("blink.cmp").get_lsp_capabilities(),
    settings = {
        Lua = {}
    }
})

vim.lsp.config("clangd", {
    capabilities =
  {
    offsetEncoding = { "utf-8", "utf-16" },
    textDocument = {
      completion = {
        editsNearCursor = true
      }
    }
  },
  require("blink.cmp").get_lsp_capabilities()
})

vim.lsp.enable({"lua_ls", "clangd"})
require("blink.cmp").setup({
  -- Disable cmdline
  cmdline = { enabled = false },

  completion = {
    -- 'prefix' will fuzzy match on the text before the cursor
    -- 'full' will fuzzy match on the text before _and_ after the cursor
    -- example: 'foo_|_bar' will match 'foo_' for 'prefix' and 'foo__bar' for 'full'
    keyword = { range = 'full' },

    -- Disable auto brackets
    -- NOTE: some LSPs may add auto brackets themselves anyway
    accept = { auto_brackets = { enabled = false }, },

    -- Don't select by default, auto insert on selection
    list = { selection = { preselect = false, auto_insert = true } },

    menu = {
      -- nvim-cmp style menu
      draw = {
        columns = {
          { "label", "label_description", gap = 1 },
          { "kind_icon", "kind" }
        },
      }
    },

    -- Show documentation when selecting a completion item
    documentation = { auto_show = true, auto_show_delay_ms = 500 },
  },

  sources = {
    -- Remove 'buffer' if you don't want text completions, by default it's only enabled when LSP returns no items
    default = { 'lsp', 'path', 'snippets', 'buffer' },
  },
  -- Experimental signature help support
  signature = { enabled = true }
})

-- Matugen theme

-- An example subset of your init.lua

local function source_matugen()
  -- Update this with the location of your output file
  local matugen_path = os.getenv("HOME") .. "/.config/nvim/generated.lua"  -- dofile doesn't expand $HOME or ~

  local file, err = io.open(matugen_path, "r")
  -- If the matugen file does not exist (yet or at all), we must initialize a color scheme ourselves
  if err ~= nil then
    -- Some placeholder theme, this will be overwritten once matugen kicks in
    vim.cmd('colorscheme base16-catppuccin-mocha')

    -- Optionally print something to the user
    vim.print("A matugen style file was not found, but that's okay! The colorscheme will dynamically change if matugen runs!")
  else
    dofile(matugen_path)
    io.close(file)
  end
end

-- Main entrypoint on matugen reloads
local function auxiliary_function()
  -- Load the matugen style file to get all the new colors
  local matugen_path = os.getenv("HOME") .. "/.config/nvim/generated.lua"
  source_matugen()

  -- Any other options you wish to set upon matugen reloads can also go here!
  vim.api.nvim_set_hl(0, "Comment", { italic = true })
end

-- Register an autocmd to listen for matugen updates
vim.api.nvim_create_autocmd("Signal", {
  pattern = "SIGUSR1",
  callback = auxiliary_function,
})

-- Additionally call this function once on startup to query for matugen's theme
-- or set a default
auxiliary_function()

