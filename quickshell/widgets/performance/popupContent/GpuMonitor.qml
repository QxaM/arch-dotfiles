import QtQuick
import Quickshell
import "../../../styles"
import "../../../components"
import "../../../processes"

PopupContent {
  id: gpuMonitor

  content: Column {
    id: content

    anchors.centerIn: parent
    padding: Style.outerMargin

    ColorizedIconImage {
      id: gpuIcon

      height: Style.widgetIconSmall
      width: Style.widgetIconSmall

      anchors.horizontalCenter: parent.horizontalCenter

      sourceImage: Quickshell.iconPath("indicator-sensors-gpu")
    }

    Grid {
      id: gpuGrid1

      columns: 3
      columnSpacing: Style.outerMargin
      rowSpacing: Style.widgetMargin
      topPadding: Style.outerMargin
      bottomPadding: Style.outerMargin

      horizontalItemAlignment: Grid.AlignHCenter
      verticalItemAlignment: Grid.AlignVCenter

      Text {
        text: "Usage%"
        color: Style.textColor
        font.weight: Style.fontWeight
      }

      Text {
        text: "Ram Usage%"
        color: Style.textColor
        font.weight: Style.fontWeight
      }

      Text {
        text: "Temperature"
        color: Style.textColor
        font.weight: Style.fontWeight
      }

      Text {
        text: GpuUsage.gpuUsage
        color: Style.textColor
      }

      Text {
        text: GpuUsage.gpuRamUsage
        color: Style.textColor
      }

      Text {
        text: GpuUsage.gpuTemperature + "°C"
        color: Style.textColor
      }
    }

    Item {
      width: gpuGrid1.width
      height: gpuGrid2.height

      anchors.horizontalCenter: parent.horizontalCenter

      Grid {
        id: gpuGrid2

        columns: 2
        columnSpacing: Style.outerMargin
        rowSpacing: Style.widgetMargin
        topPadding: Style.outerMargin
        bottomPadding: Style.outerMargin

        anchors.horizontalCenter: parent.horizontalCenter

        horizontalItemAlignment: Grid.AlignHCenter
        verticalItemAlignment: Grid.AlignVCenter

        Text {
          text: "Power"
          color: Style.textColor
          font.weight: Style.fontWeight
        }

        Text {
          text: "Fan Speed%"
          color: Style.textColor
          font.weight: Style.fontWeight
        }

        Text {
          text: GpuUsage.gpuPower + "W"
          color: Style.textColor
        }

        Text {
          text: GpuUsage.gpuFanSpeed
          color: Style.textColor
        }
      }
    }
  }
}
