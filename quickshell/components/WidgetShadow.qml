import QtQuick
import QtQuick.Effects
import "../styles"

RectangularShadow {
  required property Rectangle shadowable

  anchors.fill: shadowable
  radius: shadowable.radius
  blur: 7
  spread: -1
  offset.y: 0
  color: Qt.darker(Style.shadowColor, 1.2)
}
