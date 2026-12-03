-- ============================================================================
-- LANGUAGES: the ONE place to add / remove language support.
--
-- Each entry can have:
--   requires   = executable(s) that must exist on this machine (any of them).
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

  go = {
    requires = 'go',
    parsers = { 'go', 'gomod', 'gosum', 'gowork' },
    lsp = { gopls = {} },
    mason = { 'gopls', 'delve' }, -- delve = Go debugger
    formatters = { go = { 'gofmt' } },
  },

  rust = {
    requires = 'cargo', -- install via https://rustup.rs (also provides rustfmt)
    parsers = { 'rust', 'toml' },
    lsp = { rust_analyzer = {} },
    mason = { 'rust-analyzer', 'codelldb' }, -- codelldb = Rust debugger
    formatters = { rust = { 'rustfmt' } },
  },

  -- JavaScript / TypeScript / React / React Native / Next.js / Tailwind
  web = {
    requires = 'node',
    parsers = { 'javascript', 'typescript', 'tsx', 'jsdoc', 'json', 'css', 'html' },
    lsp = {
      ts_ls = {},
      tailwindcss = { filetypes = { 'html', 'css', 'scss', 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'vue', 'svelte', 'astro' } },
    },
    mason = { 'typescript-language-server', 'tailwindcss-language-server', 'prettier', 'js-debug-adapter' },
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
    parsers = { 'bash', 'c', 'diff', 'html', 'markdown', 'markdown_inline', 'yaml', 'sql', 'regex' },
  },
}
