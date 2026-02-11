import QtQuick
import Quickshell
import "../../../styles"
import "../../../components"
import "../../../processes"

PopupContent {
  id: cpuClocks

  content: Column {
    id: content

    anchors.centerIn: parent
    padding: Style.outerMargin

    ColorizedIconImage {
      id: cpuIcon

      height: Style.widgetIconSmall
      width: Style.widgetIconSmall

      anchors.horizontalCenter: parent.horizontalCenter

      sourceImage: Quickshell.iconPath("cpu-symbolic")
    }

    Grid {
      id: cpuGrid1

      columns: 3
      columnSpacing: Style.outerMargin
      rowSpacing: Style.widgetMargin
      topPadding: Style.outerMargin
      bottomPadding: Style.outerMargin

      horizontalItemAlignment: Grid.AlignHCenter
      verticalItemAlignment: Grid.AlignVCenter

      Text {
        text: "User%"
        color: Style.textColor
        font.weight: Style.fontWeight
      }

      Text {
        text: "System%"
        color: Style.textColor
        font.weight: Style.fontWeight
      }

      Text {
        text: "IO Wait%"
        color: Style.textColor
        font.weight: Style.fontWeight
      }

      Text {
        text: CpuUsage.userCpu
        color: Style.textColor
      }

      Text {
        text: CpuUsage.systemCpu
        color: Style.textColor
      }

      Text {
        text: CpuUsage.ioWait
        color: Style.textColor
      }
    }

    Item {
      width: cpuGrid1.width
      height: cpuGrid2.height

      anchors.horizontalCenter: parent.horizontalCenter

      Grid {
        id: cpuGrid2

        columns: 2
        columnSpacing: Style.outerMargin
        rowSpacing: Style.widgetMargin
        topPadding: Style.outerMargin
        bottomPadding: Style.outerMargin

        anchors.horizontalCenter: parent.horizontalCenter

        horizontalItemAlignment: Grid.AlignHCenter
        verticalItemAlignment: Grid.AlignVCenter

        Text {
          text: "Idle%"
          color: Style.textColor
          font.weight: Style.fontWeight
        }

        Text {
          text: "Total%"
          color: Style.textColor
          font.weight: Style.fontWeight
        }

        Text {
          text: CpuUsage.idle
          color: Style.textColor
        }

        Text {
          text: CpuUsage.cpuUsage
          color: Style.textColor
        }
      }
    }
  }
}
