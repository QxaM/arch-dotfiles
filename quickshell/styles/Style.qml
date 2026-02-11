pragma Singleton

import Quickshell
import QtQuick

Singleton {
  id: style

  // Spacing
  readonly property int outerMargin: Spacing.space2
  readonly property int widgetMargin: Spacing.space1
  readonly property int betweenWidgetsSpacing: Spacing.space2
  readonly property int performanceWidgetSpacing: Spacing.space4
  readonly property int iconSpacing: Spacing.space1px
  readonly property int weatherColumnSpacing: Spacing.space4
  readonly property int weatherRowSpacing: Spacing.space2

  readonly property int panelPadding: Spacing.space4
  readonly property int contentPanelPadding: Spacing.space3
  readonly property int albumDataMediaSpacing: Spacing.space3
  readonly property int powerButtonsSpacing: Spacing.space1

  // Size
  readonly property int barHeight: 30
  readonly property int widgetIconSmall: 24
  readonly property int fadeSize: 10
  readonly property int sliderSize: 4
  readonly property int sliderHandleSize: sliderSize * 3
  readonly property int mediaCoverArtSize: 75
  readonly property int mediaPopupSize: 200
  readonly property int systemUptimeSize: 150

  // Borders
  readonly property int lineStroke: 3
  readonly property string lineEnding: "round"
  readonly property int radius: 14

  // Text
  readonly property color textColor: ColorPallete.text
  readonly property color textOnAccent: ColorPallete.base
  readonly property int textVerticalOffset: 0
  readonly property int fontWeight: 600
  readonly property int fontExtrabold: 900
  readonly property int textSmall: 12
  readonly property int textNormal: 13
  readonly property int textLarge: 16
  readonly property int textXL: 19

  // Colors
  readonly property color mainBackground: this.setOpacity(ColorPallete.mainBg, 0.95)
  readonly property color widgetBackground: ColorPallete.surface0
  readonly property color surfaceOnWidget: ColorPallete.surface1
  readonly property color workspaceSurface: ColorPallete.surface2
  readonly property color shadowColor: ColorPallete.crust
  readonly property color accentColor: ColorPallete.lavender
  readonly property color selectColor: ColorPallete.peach
  readonly property color error: ColorPallete.red

  // Formatting
  readonly property string dateTimeFormat: "hh:mm • ddd, dd/MM"

  // Animation
  readonly property int animationLoops: 1
  readonly property int scrollSpeed: 50
  readonly property int scrollPause: 1000
  readonly property int ringSpeed: 250
  readonly property int workspaceAnimationSpeed: 100
  readonly property int workspaceEasingType: Easing.OutQuad

  function setOpacity(color: color, alpha: real): color {
    return Qt.rgba(color.r, color.g, color.b, alpha);
  }
}
