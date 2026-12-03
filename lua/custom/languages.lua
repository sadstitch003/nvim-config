-- ============================================================================
-- LANGUAGES: the ONE place to add / remove language support.
--
-- Each entry can have:
--   requires   = executable(s) that must exist on this machine (any of them),
--                or a function returning true/false for custom checks.
--                If missing, the LSP / tools / formatters for that language are
--                skipped, so the same config works on every device.
--   parsers    = Treesitter parsers (syntax highlighting). Always installed.
--   lsp        = { server_name = { settings } }  (names from :help lspconfig-all)
--   mason      = Mason package names to auto-install (:Mason to browse)
--   formatters = { filetype = { conform formatter names } }  (format on save)
--
-- To add a language: copy a block, fill it in, restart Neovim.
-- To remove one: delete (or comment out) its block.
-- ============================================================================

return {
  lua = {
    parsers = { 'lua', 'luadoc', 'vim', 'vimdoc', 'query' },
    lsp = {
      lua_ls = {
        on_init = function(client)
          client.server_capabilities.documentFormattingProvider = false -- stylua formats instead
          if client.workspace_folders then
            local path = client.workspace_folders[1].name
            if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then return end
          end
          client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
            runtime = { version = 'LuaJIT', path = { 'lua/?.lua', 'lua/?/init.lua' } },
            workspace = { checkThirdParty = false, library = vim.api.nvim_get_runtime_file('', true) },
          })
        end,
        settings = { Lua = { format = { enable = false } } },
      },
    },
    mason = { 'lua-language-server', 'stylua' },
    formatters = { lua = { 'stylua' } },
  },

  -- Go (Fiber, Gin, swag... all covered by gopls)
  go = {
    requires = 'go',
    parsers = { 'go', 'gomod', 'gosum', 'gowork' },
    lsp = { gopls = {} },
    mason = { 'gopls', 'goimports', 'delve' }, -- delve = Go debugger
    formatters = { go = { 'goimports' } }, -- gofmt formatting + adds/removes imports
  },

  rust = {
    requires = 'cargo', -- install via https://rustup.rs (also provides rustfmt)
    parsers = { 'rust', 'toml' },
    lsp = { rust_analyzer = {} },
    mason = { 'rust-analyzer', 'codelldb' }, -- codelldb = Rust debugger
    formatters = { rust = { 'rustfmt' } },
  },

  -- JavaScript / TypeScript / React / React Native / Next.js / Tailwind (NativeWind)
  -- eslint only activates in projects that have an ESLint config.
  web = {
    requires = 'node',
    parsers = { 'javascript', 'typescript', 'tsx', 'jsdoc', 'json', 'css', 'html' },
    lsp = {
      ts_ls = {},
      eslint = {},
      tailwindcss = { filetypes = { 'html', 'css', 'scss', 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'vue', 'svelte', 'astro' } },
    },
    mason = { 'typescript-language-server', 'eslint-lsp', 'tailwindcss-language-server', 'prettier', 'js-debug-adapter' },
    formatters = {
      javascript = { 'prettier' },
      javascriptreact = { 'prettier' },
      typescript = { 'prettier' },
      typescriptreact = { 'prettier' },
      json = { 'prettier' },
      css = { 'prettier' },
    },
  },

  python = {
    requires = { 'python3', 'python' },
    parsers = { 'python' },
    lsp = { pyright = {}, ruff = {} },
    mason = { 'pyright', 'ruff', 'debugpy' }, -- debugpy = Python debugger
    formatters = { python = { 'ruff_format' } },
  },

  php = {
    requires = 'php',
    parsers = { 'php' },
    lsp = { intelephense = {} }, -- formats via LSP
    mason = { 'intelephense' },
  },

  -- C / C++: clangd also formats (uses .clang-format if the project has one).
  -- For big projects, generate compile_commands.json (CMake: -DCMAKE_EXPORT_COMPILE_COMMANDS=ON).
  cpp = {
    requires = { 'clang', 'gcc', 'cl', 'cc', 'cmake' },
    parsers = { 'c', 'cpp', 'cmake' },
    lsp = { clangd = {} },
    mason = { 'clangd', 'codelldb' }, -- codelldb = debugger
  },

  -- C# / .NET: Microsoft's Roslyn server (formats via LSP). Needs the .NET SDK, not just the runtime.
  csharp = {
    requires = function()
      local dotnet = vim.fn.exepath 'dotnet'
      if dotnet == '' then return false end
      local sdk_dir = vim.fs.joinpath(vim.fs.dirname(vim.fn.resolve(dotnet)), 'sdk')
      return vim.fn.isdirectory(sdk_dir) == 1 and #vim.fn.readdir(sdk_dir) > 0
    end,
    parsers = { 'c_sharp' },
    lsp = { roslyn_ls = {} },
    mason = { 'roslyn-language-server' },
  },

  -- Swift / iOS: toolchain comes with Xcode (Mac) or swift.org (Windows/Linux).
  -- Syntax parser installs automatically the first time you open a .swift file.
  swift = {
    requires = 'swift',
    lsp = { sourcekit = {} },
    mason = { 'codelldb' }, -- debugger
    formatters = { swift = { 'swift' } }, -- `swift format` (Swift 6+)
  },

  -- Kotlin / KMP / Android: JetBrains' official Kotlin LSP. Needs a JDK installed.
  kotlin = {
    requires = 'java',
    parsers = { 'kotlin' },
    lsp = { kotlin_lsp = {} },
    mason = { 'kotlin-lsp', 'ktlint' },
    formatters = { kotlin = { 'ktlint' } },
  },

  -- Always-on extras (Markdown notes, configs, SQL for the DB client, shell)
  misc = {
    parsers = { 'bash', 'diff', 'html', 'markdown', 'markdown_inline', 'yaml', 'sql', 'regex' },
  },
}
