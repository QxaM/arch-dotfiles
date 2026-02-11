import QtQuick
import Quickshell
import "../../components"
import "../../styles"
import "../../processes"

Item {
  height: parent.height - Style.widgetMargin * 2
  implicitWidth: systemInfoIcons.width + systemInfo.radius

  WidgetShadow {
    shadowable: systemInfo
  }

  Rectangle {
    id: systemInfo

    anchors.fill: parent

    radius: parent.height / 2

    color: Style.widgetBackground

    Row {
      id: systemInfoIcons

      height: parent.height - Style.widgetMargin * 2
      width: childrenRect.width

      anchors.centerIn: parent

      spacing: Style.iconSpacing

      RoundImage {
        id: userIcon

        height: parent.height
        width: parent.height + Style.iconSpacing * 2
        anchors.verticalCenter: parent.verticalCenter

        source: SystemStatus.username ? Qt.resolvedUrl('/home/' + SystemStatus.username  + '/.face') : Quickshell.iconPath('image-missing')
      }

      NetworkIcon {
        id: networkIcon

        height: parent.height - Style.iconSpacing * 2
        width: height
        anchors.verticalCenter: parent.verticalCenter
      }

      VolumeIcon {
        id: volumeIcon

        height: parent.height - Style.iconSpacing
        width: height
        anchors.verticalCenter: parent.verticalCenter
      }
    }
  }

  WidgetMouseArea {
    anchors.fill: parent
    onClicked: PopupManager.toggle(systemPopup)
  }

  Popup {
    id: systemPopup

    anchor: systemInfo

    content: Row {
      spacing: Style.betweenWidgetsSpacing

      SystemInfoPopup {}
    }
  }
}
