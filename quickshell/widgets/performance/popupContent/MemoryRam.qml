import QtQuick
import Quickshell
import "../../../styles"
import "../../../components"
import "../../../processes"

PopupContent {
  id: memoryRam

  content: Column {
    id: content

    anchors.centerIn: parent
    padding: Style.outerMargin

    ColorizedIconImage {
      id: ramIcon

      height: Style.widgetIconSmall
      width: Style.widgetIconSmall

      anchors.horizontalCenter: parent.horizontalCenter

      sourceImage: Quickshell.iconPath("ram-symbolic")
    }

    Grid {
      id: memoryGrid1

      columns: 3
      columnSpacing: Style.outerMargin
      rowSpacing: Style.widgetMargin
      topPadding: Style.outerMargin
      bottomPadding: Style.outerMargin

      horizontalItemAlignment: Grid.AlignHCenter
      verticalItemAlignment: Grid.AlignVCenter

      Text {
        text: "Total"
        color: Style.textColor
        font.weight: Style.fontWeight
      }

      Text {
        text: "Used"
        color: Style.textColor
        font.weight: Style.fontWeight
      }

      Text {
        text: "Free"
        color: Style.textColor
        font.weight: Style.fontWeight
      }

      Text {
        text: MemoryUsage.totalMemory.toFixed(1)
        color: Style.textColor
      }

      Text {
        text: MemoryUsage.usedMemory.toFixed(1)
        color: Style.textColor
      }

      Text {
        text: MemoryUsage.freeMemory.toFixed(1)
        color: Style.textColor
      }
    }
  }
}
