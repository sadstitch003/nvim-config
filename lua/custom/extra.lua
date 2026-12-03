-- ============================================================================
-- extra.lua: workflow tools
--   terminals, sessions, database, lazygit, TODO comments, markdown,
--   debugger, inline AI autocomplete
-- ============================================================================

local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'akinsho/toggleterm.nvim',
  gh 'folke/persistence.nvim',
  gh 'tpope/vim-dadbod',
  gh 'kristijanhusak/vim-dadbod-ui',
  gh 'kristijanhusak/vim-dadbod-completion',
  gh 'kdheepak/lazygit.nvim',
  gh 'folke/todo-comments.nvim',
  gh 'MeanderingProgrammer/render-markdown.nvim',
  gh 'mfussenegger/nvim-dap',
  gh 'nvim-neotest/nvim-nio',
  gh 'rcarriga/nvim-dap-ui',
  gh 'leoluz/nvim-dap-go',
  gh 'milanglacier/minuet-ai.nvim',
}

-- [[ Terminals (for CLI AI agents) ]] ----------------------------------------
require('toggleterm').setup { size = 15, open_mapping = [[<C-\>]], direction = 'horizontal', shade_terminals = true }
vim.keymap.set('n', '<leader>t', function() vim.cmd(vim.v.count1 .. 'ToggleTerm') end, { desc = 'Toggle [T]erminal (1<leader>t, 2<leader>t...)' })
vim.keymap.set('n', '<leader>tf', '<cmd>ToggleTerm direction=float<CR>', { desc = '[T]erminal [F]loat' })
vim.keymap.set('n', '<leader>tl', '<cmd>TermSelect<CR>', { desc = '[T]erminal [L]ist' })
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- [[ Sessions ]] -------------------------------------------------------------
require('persistence').setup {}
vim.keymap.set('n', '<leader>qs', function() require('persistence').load() end, { desc = 'Restore session (this folder)' })
vim.keymap.set('n', '<leader>ql', function() require('persistence').load { last = true } end, { desc = 'Restore last session' })

-- [[ Database client ]] ------------------------------------------------------
-- Saved connections live in nvim-data (outside this git repo).
vim.g.db_ui_use_nerd_fonts = 1
vim.g.db_ui_save_location = vim.fs.joinpath(vim.fn.stdpath 'data', 'db_ui')
vim.keymap.set('n', '<leader>db', '<cmd>DBUIToggle<CR>', { desc = '[D]ata[B]ase UI' })

-- [[ Git ]] ------------------------------------------------------------------
vim.keymap.set('n', '<leader>gg', '<cmd>LazyGit<CR>', { desc = 'Lazy[G]it (stage, commit, branches, graph)' })

-- [[ TODO comments & Markdown ]] --------------------------------------------
require('todo-comments').setup { signs = false }
vim.keymap.set('n', '<leader>st', '<cmd>TodoTelescope<CR>', { desc = '[S]earch [T]ODOs' })
require('render-markdown').setup { latex = { enabled = false } }

-- [[ Debugger ]] -------------------------------------------------------------
local dap, dapui = require 'dap', require 'dapui'
dapui.setup()
dap.listeners.after.event_initialized['dapui_config'] = dapui.open
dap.listeners.before.event_terminated['dapui_config'] = dapui.close
dap.listeners.before.event_exited['dapui_config'] = dapui.close

vim.keymap.set('n', '<F5>', dap.continue, { desc = 'Debug: Start/Continue' })
vim.keymap.set('n', '<F9>', dap.toggle_breakpoint, { desc = 'Debug: Toggle Breakpoint' })
vim.keymap.set('n', '<F10>', dap.step_over, { desc = 'Debug: Step Over' })
vim.keymap.set('n', '<F11>', dap.step_into, { desc = 'Debug: Step Into' })
vim.keymap.set('n', '<S-F11>', dap.step_out, { desc = 'Debug: Step Out' })
vim.keymap.set('n', '<leader>b', dap.toggle_breakpoint, { desc = 'Debug: Toggle [B]reakpoint' })
vim.keymap.set('n', '<leader>du', dapui.toggle, { desc = '[D]ebug [U]I' })
vim.keymap.set('n', '<leader>dq', dap.terminate, { desc = '[D]ebug [Q]uit' })
-- Same actions without F keys (handy on Mac, where F keys need fn and F11 is Show Desktop)
vim.keymap.set('n', '<leader>dc', dap.continue, { desc = '[D]ebug Start/[C]ontinue' })
vim.keymap.set('n', '<leader>dn', dap.step_over, { desc = '[D]ebug [N]ext (step over)' })
vim.keymap.set('n', '<leader>di', dap.step_into, { desc = '[D]ebug Step [I]nto' })
vim.keymap.set('n', '<leader>do', dap.step_out, { desc = '[D]ebug Step [O]ut' })

-- Adapters are installed by Mason (see languages.lua); paths built portably.
local mason = vim.fs.joinpath(vim.fn.stdpath 'data', 'mason', 'packages')
local win = vim.fn.has 'win32' == 1

-- Go (delve)
require('dap-go').setup { delve = { detached = not win } }

local function installed(path) return vim.uv.fs_stat(path) ~= nil end

-- Rust, Swift, C/C++ (codelldb)
local codelldb = vim.fs.joinpath(mason, 'codelldb', 'extension', 'adapter', win and 'codelldb.exe' or 'codelldb')
if installed(codelldb) then
  dap.adapters.codelldb = {
    type = 'server',
    port = '${port}',
    executable = { command = codelldb, args = { '--port', '${port}' }, detached = not win },
  }
  local function launch(build_dir)
    return {
      {
        name = 'Launch binary',
        type = 'codelldb',
        request = 'launch',
        program = function() return vim.fn.input('Executable: ', vim.fn.getcwd() .. build_dir, 'file') end,
        cwd = '${workspaceFolder}',
      },
    }
  end
  dap.configurations.rust = launch '/target/debug/' -- after `cargo build`
  dap.configurations.swift = launch '/.build/debug/' -- after `swift build`
  dap.configurations.c = launch '/' -- pick your compiled program (build with -g)
  dap.configurations.cpp = dap.configurations.c
end

-- JavaScript / TypeScript / Next.js (js-debug-adapter)
local js_debug = vim.fs.joinpath(mason, 'js-debug-adapter', 'js-debug', 'src', 'dapDebugServer.js')
if installed(js_debug) then
  dap.adapters['pwa-node'] = {
    type = 'server',
    host = 'localhost',
    port = '${port}',
    executable = { command = 'node', args = { js_debug, '${port}' } },
  }
  for _, ft in ipairs { 'javascript', 'typescript', 'javascriptreact', 'typescriptreact' } do
    dap.configurations[ft] = {
      { name = 'Launch current file', type = 'pwa-node', request = 'launch', program = '${file}', cwd = '${workspaceFolder}' },
      {
        name = 'Attach to process (e.g. next dev --inspect)',
        type = 'pwa-node',
        request = 'attach',
        processId = require('dap.utils').pick_process,
        cwd = '${workspaceFolder}',
      },
    }
  end
end

-- Python (debugpy)
local debugpy = vim.fs.joinpath(mason, 'debugpy', 'venv', win and 'Scripts' or 'bin', win and 'python.exe' or 'python')
if installed(debugpy) then
  dap.adapters.python = { type = 'executable', command = debugpy, args = { '-m', 'debugpy.adapter' } }
  dap.configurations.python = {
    { name = 'Launch current file', type = 'python', request = 'launch', program = '${file}', cwd = '${workspaceFolder}' },
  }
end

-- [[ Inline AI autocomplete (minuet) ]] -------------------------------------
-- Off by default; <leader>ai toggles it for the current buffer.
-- Pick provider with env var MINUET_PROVIDER = kimi | claude | openrouter
-- Optional MINUET_MODEL overrides the model.
local ai = vim.env.MINUET_PROVIDER or 'kimi'
local openai_compat = {
  kimi = {
    name = 'Kimi',
    end_point = 'https://api.moonshot.ai/v1/chat/completions',
    api_key = 'MOONSHOT_API_KEY',
    model = 'kimi-k2-turbo-preview',
  },
  openrouter = {
    name = 'OpenRouter',
    end_point = 'https://openrouter.ai/api/v1/chat/completions',
    api_key = 'OPENROUTER_API_KEY',
    model = 'moonshotai/kimi-k2',
  },
}

local minuet_opts = {
  virtualtext = {
    auto_trigger_ft = {},
    keymap = { accept = '<A-a>', next = '<A-]>', prev = '<A-[>', dismiss = '<A-e>' },
  },
  provider_options = {},
}
if ai == 'claude' then
  -- Native Anthropic Messages API (key from ANTHROPIC_API_KEY)
  minuet_opts.provider = 'claude'
  minuet_opts.provider_options.claude = { model = vim.env.MINUET_MODEL or 'claude-haiku-5-5', max_tokens = 256 }
else
  local p = openai_compat[ai] or openai_compat.kimi
  p.model = vim.env.MINUET_MODEL or p.model
  p.optional = { max_tokens = 256 }
  minuet_opts.provider = 'openai_compatible'
  minuet_opts.provider_options.openai_compatible = p
end
require('minuet').setup(minuet_opts)
vim.keymap.set('n', '<leader>ai', '<cmd>Minuet virtualtext toggle<CR>', { desc = 'Toggle [AI] inline autocomplete' })
