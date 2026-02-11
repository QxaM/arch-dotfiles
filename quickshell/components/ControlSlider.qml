import QtQuick
import QtQuick.Controls
import "../styles"

Slider {
  id: slider

  required property real sliderValue

  width: parent.width

  from: 0
  to: 100
  value: sliderValue

  signal sliderMoved(newValue: real)

  background: Rectangle {
    x: slider.leftPadding
    y: slider.topPadding + slider.availableHeight / 2 - height / 2
    implicitWidth: slider.width
    implicitHeight: Style.sliderSize
    width: slider.availableWidth
    height: implicitHeight
    radius: Style.sliderSize / 2
    color: Style.surfaceOnWidget

    Rectangle {
      width: slider.visualPosition * parent.width
      height: parent.height
      color: Style.accentColor
      radius: parent.radius
    }
  }

  handle: Rectangle {
    x: slider.leftPadding + slider.visualPosition * (slider.availableWidth - width)
    y: slider.topPadding + slider.availableHeight / 2 - height / 2
    implicitWidth: 4
    implicitHeight: 15
    color: slider.pressed ? Qt.lighter(Style.textColor, 1.01) : Style.textColor
  }

  onMoved: sliderMoved(value)
}
