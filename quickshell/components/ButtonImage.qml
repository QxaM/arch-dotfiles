pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import "../styles"

Button {
  id: button

  required property url buttonIcon
  property color backgroundColor: Style.widgetBackground
  property color iconColor: Style.textColor
  property bool shadowEnabled: false
  property real buttonSize: 10
  property bool disabled: false

  width: buttonSize
  height: buttonSize

  opacity: disabled ? 0.5 : 1.0

  display: AbstractButton.IconOnly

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

  contentItem: ColorizedIconImage {
    anchors.fill: buttonBackground
    colorizationColor: (button.hovered && !button.disabled) ? Qt.lighter(button.iconColor, 1.1) : button.iconColor
    sourceImage: button.buttonIcon
  }
}
