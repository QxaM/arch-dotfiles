import QtQuick
import Quickshell
import "../../../styles"
import "../../../components"
import "../../../processes"

PopupContent {
  id: cpuTemperature

  content: Column {
    id: content

    anchors.centerIn: parent
    padding: Style.outerMargin

    ColorizedIconImage {
      id: temperatureIcon

      height: Style.widgetIconSmall
      width: Style.widgetIconSmall

      anchors.horizontalCenter: parent.horizontalCenter

      sourceImage: Quickshell.iconPath("sensors-temperature-symbolic")
    }

    Grid {
      id: cpuGrid1

      columns: 2
      columnSpacing: Style.outerMargin
      rowSpacing: Style.widgetMargin
      topPadding: Style.outerMargin
      bottomPadding: Style.outerMargin

      horizontalItemAlignment: Grid.AlignHCenter
      verticalItemAlignment: Grid.AlignVCenter

      Text {
        text: "tCtl"
        color: Style.textColor
        font.weight: Style.fontWeight
      }

      Text {
        text: "tDie"
        color: Style.textColor
        font.weight: Style.fontWeight
      }

      Text {
        text: CpuUsage.tCtl + "°C"
        color: Style.textColor
      }

      Text {
        text: CpuUsage.tDie + "°C"
        color: Style.textColor
      }
    }
  }
}
