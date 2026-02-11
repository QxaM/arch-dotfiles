import QtQuick
import QtQuick.Layouts
import Quickshell
import "../../../styles"
import "../../../components"
import "../../../processes"

RowLayout {
  id: powerControls

  anchors.horizontalCenter: parent.horizontalCenter

  Row {
    Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
    spacing: Style.powerButtonsSpacing

    ButtonImage {
      id: lock

      buttonSize: 25
      buttonIcon: Quickshell.iconPath('system-lock-screen-symbolic')

      onPressed: SystemControl.lockScreen()

      MouseArea {
        anchors.fill: parent
        onPressed: mouse => mouse.accepted = false
        cursorShape: Qt.PointingHandCursor
      }
    }

    ButtonImage {
      id: sleep

      buttonSize: 25
      buttonIcon: Quickshell.iconPath('night-light-symbolic')

      onPressed: SystemControl.suspendSystem()

      MouseArea {
        anchors.fill: parent
        onPressed: mouse => mouse.accepted = false
        cursorShape: Qt.PointingHandCursor
      }
    }

    ButtonImage {
      id: reboot

      buttonSize: 25
      buttonIcon: Quickshell.iconPath('system-reboot-symbolic')
 
      onPressed: SystemControl.rebootSystem()

      MouseArea {
        anchors.fill: parent
        onPressed: mouse => mouse.accepted = false
        cursorShape: Qt.PointingHandCursor
      }
    }

    ButtonImage {
      id: power

      buttonSize: 25
      iconColor: Style.error
      buttonIcon: Quickshell.iconPath('system-shutdown-symbolic')
 
      onPressed: SystemControl.shutdownSystem()
 
      MouseArea {
        anchors.fill: parent
        onPressed: mouse => mouse.accepted = false
        cursorShape: Qt.PointingHandCursor
      }
    }
  }
}
