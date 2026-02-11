import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import "./layout"
import "../styles"
import "../widgets/clock"
import "../widgets/performance"
import "../widgets/workspaces"
import "../widgets/mediaPlayer"
import "../widgets/systemInfo"
import "../widgets/systemTray"

PanelWindow {
  id: bar

  property var targetScreen: null

  Binding {
    target: bar
    property: "screen"
    value: bar.targetScreen
    when: bar.targetScreen !== null
  }

  anchors {
    top: true
    left: true
    right: true
  }

  implicitHeight: Style.barHeight
  color: "transparent"
  WlrLayershell.layer: WlrLayer.Top
  WlrLayershell.exclusiveZone: implicitHeight

  Rectangle {
    id: barRectangle
    anchors.fill: parent

    color: Style.mainBackground

    Layout {
      leftCluster: RowLayout {
        anchors.centerIn: parent
        height: bar.height
        spacing: Style.performanceWidgetSpacing

        Clock {}
        PerformanceWidget {}
      }
      centerCluster: RowLayout {
        anchors.centerIn: parent
        height: bar.height

        WorkspaceWidget {
          targetScreen: bar.targetScreen
        }
      }
      rightCluster: RowLayout {
        anchors.centerIn: parent
        height: bar.height
        spacing: Style.betweenWidgetsSpacing

        MediaPlayerWidget {}
        SystemTrayWidget {}
        SystemInfoWidget {}
      }
    }
  }
}
