# Alacritty terminal configuration (Linux)
# https://alacritty.org/config-alacritty.html
let metadata = import "../metadata.ncl" in
let { Order, .. } = import "../order.contract.ncl" in
{
  blend = {
    when = { os = ["linux"] },
    prefix = ["~/.config/alacritty/"],
    files = [
      {
        name = "alacritty.toml",
        from_config = {
          window = {
            decorations =
              metadata.os
              |> match {
                "darwin" => "Buttonless",
                _ => "None",
              },

            opacity =
              metadata.os
              |> match {
                "darwin" => 0.8,
                _ => 0.7,
              },
          },

          terminal.shell = {
            program = "/usr/bin/env",
            args = ["nu"],
          },

          font = {
            size = 16.0,
            bold = { family = "Iosevka Term Slab", style = "Bold" },
            bold_italic = { family = "Iosevka Term Slab", style = "Bold Italic" },
            italic = { family = "Iosevka Term Slab", style = "Italic" },
            normal = { family = "Iosevka Term Slab", style = "Regular" },
          },
        }
      },
    ],
  },
} | Order
