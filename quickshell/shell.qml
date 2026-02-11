import Quickshell
import QtQuick
import "bar"

ShellRoot {
  id: root

  Variants {
    model: Quickshell.screens
    Bar {
      required property var modelData
      targetScreen: modelData
    }
  }
}
