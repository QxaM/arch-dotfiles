import QtQuick
import "../../styles"
import "../../processes"
import "../../components"
import "./popupContent"

Item {
  id: gpuMonitor

  readonly property real gpuUsage: GpuUsage.gpuUsage

  MonitorRing {
    id: monitorRing

    actualUsage: gpuMonitor.gpuUsage
    maxUsage: 100

    height: parent.height
    width: parent.height
  }

  Icon {
    id: icon
    icon: "󰢮"
    iconSize: 16
    iconColor: Style.textColor
  }

  WidgetMouseArea {
    width: parent.height
    height: parent.height
    anchors.centerIn: parent
    onClicked: PopupManager.toggle(gpuMonitorPopup)
  }

  Popup {
    id: gpuMonitorPopup

    anchor: gpuMonitor

    content: Row {
      spacing: Style.betweenWidgetsSpacing

      GpuMonitor {}
    }
  }
}
