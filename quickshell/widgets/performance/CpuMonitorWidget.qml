import QtQuick
import "./popupContent"
import "../../styles"
import "../../processes"
import "../../components"

Item {
  id: cpuMonitor

  readonly property real cpuUsage: CpuUsage.cpuUsage

  MonitorRing {
    id: monitorRing

    actualUsage: cpuMonitor.cpuUsage
    maxUsage: 100

    height: parent.height
    width: parent.height
  }

  Icon {
    id: icon
    icon: ""
    iconSize: 14
    iconColor: Style.textColor
  }

  WidgetMouseArea {
    width: parent.height
    height: parent.height
    anchors.centerIn: parent
    onClicked: PopupManager.toggle(cpuMonitorPopup)
  }

  Popup {
    id: cpuMonitorPopup

    anchor: cpuMonitor

    content: Row {
      spacing: Style.betweenWidgetsSpacing

      CpuClocks {}
      CpuTemperature {}
    }
  }
}
