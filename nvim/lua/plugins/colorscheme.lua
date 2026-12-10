return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = true,
    opts = {
      flavour = "mocha",
      transparent_background = true,
    },
  },

  {
    "sainnhe/gruvbox-material",
    lazy = true, -- 建议也 lazy，别强行抢启动
    init = function()
      -- 必须在加载 colorscheme 前设置的全局变量放 init
      vim.g.gruvbox_material_background = "soft" -- hard | medium | soft
      vim.g.gruvbox_material_foreground = "material" -- material | mix | original
      vim.g.gruvbox_material_enable_italic = 1
      vim.g.gruvbox_material_enable_bold = 1

      -- 透明背景开关 ✅
      vim.g.gruvbox_material_transparent_background = 1

      -- 诊断 / LSP
      vim.g.gruvbox_material_diagnostic_virtual_text = "colored"
      vim.g.gruvbox_material_diagnostic_text_highlight = 1
      vim.g.gruvbox_material_diagnostic_line_highlight = 1
      vim.g.gruvbox_material_diagnostic_signs = 1
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = {
      -- 跟随终端背景：深色 catppuccin-mocha，浅色 rose-pine-dawn
      colorscheme = function()
        local current
        local function apply()
          local want = vim.o.background == "light" and "rose-pine-dawn" or "catppuccin-mocha"
          if want ~= current then
            current = want
            vim.cmd.colorscheme(want)
          end
        end
        apply()

        -- 终端切换明暗时 nvim 会更新 'background'；主题加载时也会设置它，
        -- 所以用 current 记录（rose-pine-dawn 的 colors_name 是 "rose-pine"），只在目标变化时切换
        vim.api.nvim_create_autocmd("OptionSet", {
          group = vim.api.nvim_create_augroup("auto_colorscheme", { clear = true }),
          pattern = "background",
          callback = function()
            vim.schedule(apply)
          end,
        })
      end,
    },
  },
}
