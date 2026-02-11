pragma Singleton

import Quickshell
import QtQuick

Singleton {
  id: workspaceState

  enum WorkspaceState {
    Empty,
    Created,
    Active
  }
}
