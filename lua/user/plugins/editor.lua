return {
  {
    "folke/which-key.nvim",
  },

  {
    "nvim-lualine/lualine.nvim",
    opts = {
      extensions = { "neo-tree" },
      theme = "base16",
    },
  },

  {
    "akinsho/bufferline.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        themable = true,
        separator_style = "thin",
        always_show_bufferline = false,
        show_close_icon = false,
        show_buffer_close_icon = false,
      },
      highlights = {
        -- Empty bar space
        fill = { bg = "NONE" },
        
        -- Inactive tabs
        background = { bg = "NONE" },
        close_button = { bg = "NONE" },
        separator = { bg = "NONE" },
        modified = { bg = "NONE" },
        duplicate = { bg = "NONE" },
        
        -- Visible (unfocused split) tabs
        buffer_visible = { bg = "NONE" },
        close_button_visible = { bg = "NONE" },
        separator_visible = { bg = "NONE" },
        modified_visible = { bg = "NONE" },
        duplicate_visible = { bg = "NONE" },
        
        -- Active tab (set bg = "NONE" here too if you want the active tab completely transparent)
        buffer_selected = { bg = "NONE", bold = true, italic = false },
        close_button_selected = { bg = "NONE" },
        separator_selected = { bg = "NONE" },
        modified_selected = { bg = "NONE" },
        duplicate_selected = { bg = "NONE" },
        indicator_selected = { bg = "NONE" },
        
        -- Offset title area (e.g., if you use Neo-tree or snacks explorer)
        offset_separator = { bg = "NONE" },
      },
    },
  },

  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "mrbjarksen/neo-tree-diagnostics.nvim",
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    lazy = false, -- neo-tree will lazily load itself  
  },
}
