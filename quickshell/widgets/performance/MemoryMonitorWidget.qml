import QtQuick
import "../../styles"
import "../../processes"
import "../../components"
import "./popupContent"

Item {
  id: memoryMonitor

  readonly property real memoryUsage: MemoryUsage.memoryUsage
  readonly property real totalMemory: MemoryUsage.totalMemory

  MonitorRing {
    id: monitorRing

    actualUsage: memoryMonitor.memoryUsage
    maxUsage: memoryMonitor.totalMemory

    height: parent.height
    width: parent.height
  }

  Icon {
    id: icon
    icon: ""
    iconSize: 13
    iconColor: Style.textColor
  }

  WidgetMouseArea {
    width: parent.height
    height: parent.height
    anchors.centerIn: parent
    onClicked: PopupManager.toggle(memoryMonitorPopup)
  }

  Popup {
    id: memoryMonitorPopup

    anchor: memoryMonitor

    content: Row {
      spacing: Style.betweenWidgetsSpacing

      MemoryRam {}
      MemorySwap {}
    }
  }
}
