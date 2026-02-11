import QtQuick
import Quickshell
import "../styles"

Item {
  id: popup

  required property Item anchor
  required property Item content

  signal closed

  function open() {
    frame.visible = true;
  }

  function close() {
    closed();
    frame.visible = false;
  }

  PopupWindow {
    id: frame

    anchor.item: popup.anchor

    implicitWidth: popupBackground.implicitWidth + Style.outerMargin
    implicitHeight: popupBackground.implicitHeight + Style.outerMargin
    anchor.rect {
      y: Style.barHeight - Style.outerMargin / 2
      x: -Style.outerMargin / 2
    }

    color: "transparent"

    WidgetShadow {
      shadowable: popupBackground
      blur: 6
      spread: 1
    }

    Rectangle {
      id: popupBackground

      implicitWidth: contentBody.implicitWidth + Style.panelPadding
      implicitHeight: contentBody.implicitHeight + Style.panelPadding

      anchors.centerIn: parent

      color: Style.mainBackground
      radius: Style.radius

      Rectangle {
        id: contentBody

        implicitWidth: popup.content.implicitWidth
        implicitHeight: popup.content.implicitHeight

        anchors.centerIn: parent

        color: "transparent"
      }
    }
  }

  Component.onCompleted: {
    popup.content.parent = contentBody;
  }
}
