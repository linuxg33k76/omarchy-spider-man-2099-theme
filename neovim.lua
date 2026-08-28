return {
  {
    "omacom-io/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      colors = {
        bg         = "#111322",
        dark_bg    = "#0d0e1a",
        darker_bg  = "#090a11",
        lighter_bg = "#292b38",

        fg         = "#D0DADC",
        dark_fg    = "#9ca4a5",
        light_fg   = "#d7e0e1",
        bright_fg  = "#dce3e5",
        muted      = "#6e6f75",

        red        = "#d85a4e",
        yellow     = "#a37f56",
        orange     = "#de7369",
        green      = "#977945",
        cyan       = "#558daa",
        blue       = "#6e81c3",
        purple     = "#b0746e",
        brown      = "#85453f",

        bright_red    = "#ff7a69",
        bright_yellow = "#cca46d",
        bright_green  = "#bf9e58",
        bright_cyan   = "#75b2d8",
        bright_blue   = "#91a3f8",
        bright_purple = "#db968e",

        accent               = "#6e81c3",
        cursor               = "#D0DADC",
        foreground           = "#D0DADC",
        background           = "#111322",
        selection             = "#292b38",
        selection_foreground = "#D0DADC",
        selection_background = "#292b38",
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
