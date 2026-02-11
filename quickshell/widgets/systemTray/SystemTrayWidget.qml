import QtQuick
import Quickshell
import "../../components"
import "../../styles"
import "../../processes"

Item {
  height: parent.height - Style.widgetMargin * 2
  implicitWidth: systemTray.implicitWidth

  visible: SystemStatus.trayElementCount != 0

  WidgetShadow {
    shadowable: systemTray
  }

  Rectangle {
    id: systemTray

    radius: parent.height / 2

    height: parent.height
    implicitWidth: iconRow.implicitWidth + radius

    color: Style.widgetBackground

    Row {
      id: iconRow

      height: parent.height - 2 * Style.widgetMargin
      anchors.centerIn: parent
      spacing: Style.iconSpacing

      Repeater {
        model: SystemStatus.trayElementCount

        ColorizedIconImage {
          id: trayIcon

          height: parent.height
          width: parent.height
          colorize: true

          required property string modelData

          sourceImage: SystemStatus.tray[modelData]?.icon || Quickshell.iconPath('image-missing')
        }
      }
    }
  }
}
