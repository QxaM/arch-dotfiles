import QtQuick
import "../styles"

Rectangle {
  id: popupContent

  required property Item content

  color: Style.widgetBackground
  radius: Style.radius - Style.panelPadding / 2

  implicitWidth: content.implicitWidth
  implicitHeight: content.implicitHeight

  Component.onCompleted: {
    content.parent = popupContent
  }
}
