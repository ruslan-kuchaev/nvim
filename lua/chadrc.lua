-- This file needs to have same structure as nvconfig.lua 
-- jjj
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@class ChadrcConfig
local M = {}


-- ==================== БАЗОВЫЕ НАСТРОЙКИ ТЕМ ====================
M.base46 = {
  theme = "gatekeeper",
  transparency = true,
  theme_toggle = { "gatekeeper", "one_light" },
  
  hl_add = {
    MyCustomHighlight = { fg = "green", bg = "black", bold = true },
  },
  
  hl_override = {
    Normal = { bg = "black2" },
    NormalFloat = { bg = "black" },
    Comment = { italic = true, fg = "grey" },
    Visual = { bg = "blue", fg = "black" },
    Search = { bg = "yellow", fg = "black" },
    Pmenu = { bg = "black2" },
    PmenuSel = { bg = "blue" },
    LineNr = { fg = "grey" },
    CursorLineNr = { fg = "white" },
    WinSeparator = { fg = "grey" },
  },
  
  -- ИСПРАВЛЕННЫЙ СПИСОК ИНТЕГРАЦИЙ (убраны отсутствующие плагины)
  integrations = {
    "trouble",
    "whichkey",
    "hop",
    "dap",
    -- Добавляйте только те интеграции, плагины которых установлены!
  },
  
 
}

-- ==================== НАСТРОЙКИ ИНТЕРФЕЙСА ====================
M.ui = {
  statusline = {
    theme = "minimal",

    separator_style = "block",
  },
  
  tabufline = {
    enabled = true,
    lazyload = true,
    bufwidth = 21,
  },
  
  cmp = {
    lspkind_text = true,
    style = "default",
    format_colors = {
      lsp = true,
      tabnine = true,
      luasnip = true,
      buffer = true,
      path = true,
      treesitter = true,
      tailwind = true,
    },
  },
  
  telescope = {
    style = "borderless",
  },
  
  nvdash = {
    load_on_startup = true,
    header = {
      "                            ",
      "     ▄▄         ▄ ▄▄▄▄▄▄▄   ",
      "   ▄▀███▄     ▄██ █████▀    ",
      "   ██▄▀███▄   ███           ",
      "   ███  ▀███▄ ███           ",
      "   ███    ▀██ ███           ",
      "   ███      ▀ ███           ",
      "   ▀██ █████▄▀█▀▄██████▄    ",
      "     ▀ ▀▀▀▀▀▀▀ ▀▀▀▀▀▀▀▀▀▀   ",
      "                            ",
      "     Powered By  NvChad   ",
      "                            ",
    },
  },
}

-- ==================== НАСТРОЙКИ ТЕРМИНАЛА ====================
M.term = {
  base46_colors = true,
  winopts = {
    number = false,
    relativenumber = false,
    signcolumn = "no",
  },
  sizes = {
    sp = 0.3,
    vsp = 0.2,
    ["bo sp"] = 0.3,
    ["bo vsp"] = 0.2,
  },
  float = {
    relative = "editor",
    row = 0.3,
    col = 0.25,
    width = 0.5,
    height = 0.4,
    border = "single",
  },
}

-- ==================== НАСТРОЙКИ LSP ====================
M.lsp = {
  signature = true,
  renamer = true,
}

-- ==================== ПОДСВЕТКА ЦВЕТОВ ====================
M.colorify = {
  enabled = true,
  mode = "virtual",
  virt_text = "󱓻 ",
  highlight = {
    hex = true,
    lspvars = true,
  },
}

-- ==================== ШПАРГАЛКА ====================
M.cheatsheet = {
  theme = "grid",
  excluded_groups = {
    "terminal (t)",
    "autopairs",
    "Nvim",
    "Opens",
  },
}


-- ==================== MASON ====================
M.mason = {
  pkgs = {
    "prettier",
    "stylua",
    "black",
  },
  skip = {
    "tsserver",
  },
}

return M
