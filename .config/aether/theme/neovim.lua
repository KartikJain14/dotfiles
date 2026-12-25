return {
  {
    "bjarneo/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      colors = {
        bg         = "#00000A",
        dark_bg    = "#000008",
        darker_bg  = "#000005",
        lighter_bg = "#1a1a23",

        fg         = "#AFECF6",
        dark_fg    = "#83b1b9",
        light_fg   = "#bbeff7",
        bright_fg  = "#c3f1f8",
        muted      = "#65686e",

        red        = "#8c8bc8",
        yellow     = "#74ffff",
        orange     = "#9d9cd0",
        green      = "#62d0f1",
        cyan       = "#6ce5ff",
        blue       = "#5080b7",
        purple     = "#88a6f5",
        brown      = "#5e5e7d",

        bright_red    = "#a09feb",
        bright_yellow = "#38ffff",
        bright_green  = "#4eebff",
        bright_cyan   = "#5effff",
        bright_blue   = "#5995da",
        bright_purple = "#96baff",

        accent               = "#5080b7",
        cursor               = "#AFECF6",
        foreground           = "#AFECF6",
        background           = "#00000A",
        selection             = "#1a1a23",
        selection_foreground = "#AFECF6",
        selection_background = "#1a1a23",
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "aether",
    },
  },
}
