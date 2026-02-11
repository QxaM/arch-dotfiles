import QtQuick
import "../../styles"

Rectangle {
  id: workspaceBox

  required property int index
  required property int targetMonitorId
  required property real itemSize
  required property int workspaceState

  readonly property int workspaceId: workspaceIdForIndex(index)
  readonly property real preferredHeight: itemSize
  readonly property real preferredWidth: calculateItemWidth(workspaceState)
  readonly property color activeColor: Qt.rgba(Style.accentColor.r, Style.accentColor.g, Style.accentColor.b, 0.7)

  width: preferredWidth
  height: preferredHeight
  radius: preferredHeight / 2

  color: workspaceState === WorkspaceState.Active ? activeColor : Style.workspaceSurface
  opacity: workspaceState === WorkspaceState.Empty ? 0.3 : 1.0

  Text {
    id: textText
    anchors.centerIn: parent

    color: Style.textColor
    font.pixelSize: (Math.min(parent.width, parent.height) / 2) + 1
    font.weight: 900
    text: workspaceBox.workspaceId
  }

  function workspaceIdForIndex(index: int): int {
    // Formula creates odd workspaces ids on first monitor and even on second monitor
    // Example on monitor id: 0 -> index: 0,1,2,3 -> workspaceId -> 1,3,5,7
    return targetMonitorId + (2 * index + 1);
  }

  function calculateItemWidth(workspaceState: int): real {
    return workspaceState === WorkspaceState.Active ? itemSize * 1.8 : itemSize;
  }

  Behavior on width {
    NumberAnimation {
      duration: Style.workspaceAnimationSpeed
      easing.type: Style.workspaceEasingType
    }
  }

  Behavior on color {
    ColorAnimation {
      duration: Style.workspaceAnimationSpeed
      easing.type: Style.workspaceEasingType
    }
  }
}
