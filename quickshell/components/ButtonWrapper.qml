pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import "../styles"

Button {
  id: button

  required property string buttonText
  property color backgroundColor: Style.widgetBackground
  property color textColor: Style.textColor
  property bool shadowEnabled: false
  property real buttonSize: 10
  property bool disabled: false

  width: buttonSize
  height: buttonSize

  text: buttonText

  opacity: disabled ? 0.5 : 1.0

  display: AbstractButton.TextOnly

  signal buttonClicked

  onClicked: {
    if (disabled) {
      return;
    }
    buttonClicked();
  }

  background: Rectangle {
    id: buttonBackground
    implicitWidth: button.buttonSize
    implicitHeight: button.buttonSize
    color: (button.hovered && !button.disabled) ? Qt.lighter(button.backgroundColor, 1.1) : button.backgroundColor
    layer.enabled: true
    layer.effect: MultiEffect {
      shadowEnabled: button.shadowEnabled && !button.disabled
      shadowBlur: button.hovered ? 1 : 0.1
      blurMax: 1
      shadowColor: Qt.darker(Style.shadowColor, 1.2)
    }
  }

  contentItem: Text {
    anchors.fill: buttonBackground
    text: button.text
    font: button.font
    color: (button.hovered && !button.disabled) ? Qt.lighter(button.textColor, 1.1) : button.textColor

    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter
  }
}
