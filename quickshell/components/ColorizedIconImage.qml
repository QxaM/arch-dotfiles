import QtQuick
import QtQuick.Effects
import "../styles"

Item {
  id: colorizedIcon

  property alias colorizationBrightness: iconColorization.brightness
  property color colorizationColor: Style.textColor
  property bool colorize: true
  required property url sourceImage

  Image {
    id: iconImage

    height: parent.height
    width: height
    anchors.centerIn: parent

    source: colorizedIcon.sourceImage
  }

  MultiEffect {
    id: iconColorization
    source: iconImage
    anchors.fill: iconImage
    colorization: colorizedIcon.colorize ? 1 : 0
    colorizationColor: colorizedIcon.colorizationColor
  }
}
