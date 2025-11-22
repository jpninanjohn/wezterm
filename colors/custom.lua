-- A slightly altered version of catppucchin mocha
-- stylua: ignore
local mocha = {
   rosewater = '#f5e0dc',
   flamingo  = '#f2cdcd',
   pink      = '#f5c2e7',
   mauve     = '#cba6f7',
   red       = '#f38ba8',
   maroon    = '#eba0ac',
   peach     = '#fab387',
   yellow    = '#f9e2af',
   green     = '#a6e3a1',
   teal      = '#94e2d5',
   sky       = '#89dceb',
   sapphire  = '#74c7ec',
   blue      = '#89b4fa',
   lavender  = '#b4befe',
   text      = '#cdd6f4',
   subtext1  = '#bac2de',
   subtext0  = '#a6adc8',
   overlay2  = '#9399b2',
   overlay1  = '#7f849c',
   overlay0  = '#6c7086',
   surface2  = '#585b70',
   surface1  = '#45475a',
   surface0  = '#313244',
   base      = '#1f1f28',
   mantle    = '#181825',
   crust     = '#11111b',
}

local colorscheme = {
   foreground = mocha.text,
   background = mocha.base,
   cursor_bg = '#fab387',
   cursor_border = '#fab387',
   cursor_fg = mocha.crust,
   selection_bg = mocha.surface2,
   selection_fg = mocha.text,
   ansi = {
      '#585b70', -- black (visible against dark background)
      '#89dceb', -- red (light blue for dropdown)
      '#13A10E', -- green
      '#fab387', -- orange (bright for text visibility)
      '#89b4fa', -- blue (bright for visibility)
      '#881798', -- magenta/purple
      '#3A96DD', -- cyan
      '#cdd6f4', -- white (lighter for better contrast)
   },
   brights = {
      '#585b70', -- bright black (visible gray)
      '#E74856', -- red
      '#16C60C', -- green
      '#F9F1A5', -- yellow
      '#89b4fa', -- blue (bright for visibility)
      '#B4009E', -- magenta/purple
      '#61D6D6', -- cyan
      '#F2F2F2', -- white
   },
   tab_bar = {
      background = 'rgba(0, 0, 0, 0.4)',
      active_tab = {
         bg_color = mocha.surface2,
         fg_color = mocha.text,
      },
      inactive_tab = {
         bg_color = mocha.surface0,
         fg_color = mocha.subtext1,
      },
      inactive_tab_hover = {
         bg_color = mocha.surface0,
         fg_color = mocha.text,
      },
      new_tab = {
         bg_color = mocha.base,
         fg_color = mocha.text,
      },
      new_tab_hover = {
         bg_color = mocha.mantle,
         fg_color = mocha.text,
         italic = true,
      },
   },
   visual_bell = mocha.red,
   indexed = {
      [16] = '#1e1e2e',  -- dark instead of peach
      [17] = mocha.rosewater,
   },
   scrollbar_thumb = mocha.surface2,
   split = mocha.overlay0,
   compose_cursor = mocha.flamingo,
   
   -- Copy mode highlight colors for better dropdown visibility
   copy_mode_active_highlight_bg = { Color = '#1e1e2e' },
   copy_mode_active_highlight_fg = { Color = '#cdd6f4' },
   copy_mode_inactive_highlight_bg = { Color = '#313244' },
   copy_mode_inactive_highlight_fg = { Color = '#bac2de' },
}

return colorscheme
