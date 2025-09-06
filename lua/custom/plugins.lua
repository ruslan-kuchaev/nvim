return {
  -- Эта таблица будет объединена со стандартными настройками conform-nvim
  ["stevearc/conform-nvim"] = {
    opts = {
      -- Укажите здесь ваши форматтеры
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "black" },

        -- Prettier для веб-разработки
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        css = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
      },

      -- Включаем форматирование при сохранении файла
      format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
      },
    },
  },
}
