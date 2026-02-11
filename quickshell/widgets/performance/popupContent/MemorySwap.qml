import QtQuick
import Quickshell
import "../../../styles"
import "../../../components"
import "../../../processes"

PopupContent {
  id: swapRam

  content: Column {
    id: content

    anchors.centerIn: parent
    padding: Style.outerMargin

    ColorizedIconImage {
      id: swapIcon

      height: Style.widgetIconSmall
      width: Style.widgetIconSmall

      anchors.horizontalCenter: parent.horizontalCenter

      sourceImage: Quickshell.iconPath("swap-panels")
    }

    Grid {
      id: swapGrid1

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
        text: MemoryUsage.totalSwap.toFixed(1)
        color: Style.textColor
      }

      Text {
        text: MemoryUsage.usedSwap.toFixed(1)
        color: Style.textColor
      }

      Text {
        text: MemoryUsage.freeSwap.toFixed(1)
        color: Style.textColor
      }
    }
  }
}
