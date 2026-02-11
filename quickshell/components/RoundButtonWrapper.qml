pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import "../styles"

RoundButton {
  id: playButton

  required property string buttonText
  property color backgroundColor: Style.widgetBackground
  property color textColor: Style.textColor
  property bool shadowEnabled: false

  text: buttonText

  display: AbstractButton.TextOnly

  background: Rectangle {
    id: buttonBackground
    color: playButton.hovered ? Qt.lighter(playButton.backgroundColor, 1.1) : playButton.backgroundColor
    radius: playButton.radius
    layer.enabled: true
    layer.effect: MultiEffect {
      shadowEnabled: playButton.shadowEnabled
      shadowBlur: playButton.hovered ? 1 : 0.1
      blurMax: 1
      shadowColor: Qt.darker(Style.shadowColor, 1.2)
    }
  }

  contentItem: Text {
    text: playButton.text
    font: playButton.font
    color: playButton.hovered ? Qt.lighter(playButton.textColor, 1.1) : playButton.textColor

    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter
  }
}
