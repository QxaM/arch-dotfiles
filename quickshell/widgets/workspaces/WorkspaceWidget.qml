pragma ComponentBehavior: Bound

import Quickshell.Hyprland
import QtQuick
import "../../styles"
import "../../components"

Item {
  id: workspaceWidget

  required property var targetScreen
  readonly property int maxWorkspacesOnMonitor: 4
  readonly property list<HyprlandWorkspace> existingWorkspaces: {
    return Hyprland.workspaces.values.filter(workspace => workspace.lastIpcObject.monitorID === targetMonitorId);
  }
  readonly property list<int> existingWorkspaceIds: {
    return existingWorkspaces.map(workspace => workspace.lastIpcObject.id);
  }
  readonly property int activeWorkspaceId: {
    return workspaceWidget.existingWorkspaces.find(workspace => workspace.active)?.id || -1;
  }
  property int targetMonitorId

  height: parent.height - Style.widgetMargin * 2
  implicitWidth: 125

  Binding {
    target: workspaceWidget
    property: "targetMonitorId"
    value: Hyprland.monitorFor(workspaceWidget.targetScreen).id
    when: workspaceWidget.targetScreen !== null
  }

  WidgetShadow {
    shadowable: background
  }

  Rectangle {
    id: background

    anchors.fill: parent

    color: Style.widgetBackground

    radius: parent.height / 2

    Row {
      id: workspaceRow
      readonly property real itemSize: (workspaceWidget.height / 2) + Style.widgetMargin

      anchors.horizontalCenter: parent.horizontalCenter
      anchors.verticalCenter: parent.verticalCenter
      anchors.verticalCenterOffset: (itemSize % 2) / 2.0

      spacing: Style.outerMargin

      Repeater {
        id: repeater
        model: workspaceWidget.maxWorkspacesOnMonitor

        WorkspaceBox {
          targetMonitorId: workspaceWidget.targetMonitorId
          itemSize: workspaceRow.itemSize
          workspaceState: workspaceWidget.workspaceStateFor(workspaceId)
        }
      }
    }
  }

  function workspaceStateFor(workspaceId: int): int {
    if (workspaceId === activeWorkspaceId) {
      return WorkspaceState.Active;
    }

    if (existingWorkspaceIds.includes(workspaceId)) {
      return WorkspaceState.Created;
    }

    return WorkspaceState.Empty;
  }
}
