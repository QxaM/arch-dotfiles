pragma Singleton

import Quickshell
import QtQuick

Singleton {
  id: pallete

  readonly property string name: "catppuccin-mocha"

  // Accent colors
  readonly property color rosewater: "#f5e0dc"
  readonly property color flamingo: "#f2cdcd"
  readonly property color pink: "#f5c2e7"
  readonly property color mauve: "#cba6f7"
  readonly property color red: "#f38ba8"
  readonly property color maroon: "#eba0ac"
  readonly property color peach: "#fab387"
  readonly property color yellow: "#f9e2af"
  readonly property color green: "#a6e3a1"
  readonly property color teal: "#94e2d5"
  readonly property color sky: "#89dceb"
  readonly property color saphire: "#74c7ec"
  readonly property color blue: "#89b4fa"
  readonly property color lavender: "#b4befe"

  // Base
  readonly property color text: "#cdd6f4"
  readonly property color subtext1: "#bac2de"
  readonly property color subtext0: "#a6adc8"
  readonly property color accent: this.lavender

  readonly property color base: "#1e1e2e"
  readonly property color mantle: "#181825"
  readonly property color crust: "#11111b"

  // Overlay
  readonly property color overlay2: "#9399b2"
  readonly property color overlay1: "#7f849c"
  readonly property color overlay0: "#6c7086"

  // Surface
  readonly property color surface2: "#585b70"
  readonly property color surface1: "#45475a"
  readonly property color surface0: "#313244"

  // Background
  readonly property color mainBg: this.base
  readonly property color secondaryBg1: this.crust
  readonly property color secondaryBg0: this.mantle

  // Text
  readonly property color textBody: this.text
  readonly property color mainHeadline: this.text
  readonly property color labelHeadline1: this.subtext1
  readonly property color labelHeadline0: this.subtext0
  readonly property color subtleText: this.overlay1
  readonly property color onAccent: this.base
  readonly property color link: this.blue
  readonly property color success: this.green
  readonly property color warning: this.yellow
  readonly property color error: this.red
  readonly property color tag: this.blue
  readonly property color selectionBackground: "#4D9399b2"
  readonly property color cursor: this.lavender

  // Border
  readonly property color activeBorder: this.lavender
  readonly property color inactiveBorder: this.overlay0
  readonly property color bellBorder: this.yellow
}
