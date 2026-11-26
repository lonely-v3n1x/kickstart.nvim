-- Flutter/Dart + Kotlin language support.
-- LSP is provided by the SDKs themselves, not by Mason:
--   Dart  -> `dart language-server` (bundled with Flutter)
--   Kotlin -> kotlin-language-server (installed via Mason)
return {
  {
    'neovim/nvim-lspconfig',
    init = function()
      vim.filetype.add({ extension = { dart = 'dart' } })

      local dart = vim.fn.exepath('dart')
      if dart == '' then
        dart = vim.fn.expand('~/development/flutter/bin/dart')
      end

      vim.lsp.config('dartls', {
        cmd = { dart, 'language-server', '--protocol=lsp' },
        root_markers = { 'pubspec.yaml', 'analysis_options.yaml', '.git' },
        settings = {
          dart = {
            lineLength = 100,
            completeFunctionCalls = true,
            updateImportsOnRename = true,
          },
        },
      })
      vim.lsp.enable('dartls')

      -- Resolve the server binary explicitly: Mason's bin dir is only added to
      -- PATH after mason.nvim has loaded, which is not guaranteed here.
      local kls = vim.fn.exepath('kotlin-language-server')
      if kls == '' then
        local mason_bin = vim.fs.joinpath(vim.fn.stdpath('data'), 'mason', 'bin', 'kotlin-language-server')
        if vim.uv.fs_stat(mason_bin) then
          kls = mason_bin
        end
      end

      if kls ~= '' then
        vim.lsp.config('kotlin_language_server', {
          cmd = { kls },
          root_markers = {
            'settings.gradle.kts',
            'settings.gradle',
            'build.gradle.kts',
            'build.gradle',
            '.git',
          },
        })
        vim.lsp.enable('kotlin_language_server')
      end
    end,
  },
}
