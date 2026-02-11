import QtQuick
import "../styles"

Rectangle {
  id: separator

  anchors.left: parent.left
  anchors.right: parent.right
  anchors.margins: parent.padding ? parent.padding : Style.outerMargin

  height: 1

  color: Style.surfaceOnWidget
}
