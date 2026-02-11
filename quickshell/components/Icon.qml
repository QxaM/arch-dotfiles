import QtQuick

Item {
  anchors.centerIn: parent
  anchors.fill: parent

  property var iconTransform: []
  property int iconSize
  required property string icon
  required property color iconColor

  Text {
    id: icon
    anchors.centerIn: parent

    transform: parent.iconTransform

    font.pixelSize: parent.iconSize
    text: parent.icon
    color: parent.iconColor
  }
}
