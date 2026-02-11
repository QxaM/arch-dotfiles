import QtQuick
import QtQuick.Layouts
import "../../styles"

RowLayout {
  id: performanceWidget
  spacing: -4 * Style.widgetMargin + this.height + Style.widgetMargin

  CpuMonitorWidget {
    id: cpuMonitor

    Layout.fillWidth: true
    Layout.fillHeight: true
    Layout.margins: Style.widgetMargin
    Layout.alignment: Qt.AlignVCenter
  }

  MemoryMonitorWidget {
    Layout.fillWidth: true
    Layout.fillHeight: true
    Layout.margins: Style.widgetMargin
    Layout.alignment: Qt.AlignVCenter
  }

  GpuMonitorWidget {
    Layout.fillWidth: true
    Layout.fillHeight: true
    Layout.margins: Style.widgetMargin
    Layout.alignment: Qt.AlignVCenter
  }
}
