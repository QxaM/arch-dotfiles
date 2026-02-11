pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
  id: memoryUsage

  property real memoryUsage
  property real freeMemory
  property real usedMemory
  property real totalMemory
  property real freeSwap
  property real usedSwap
  property real totalSwap

  Process {
    id: memoryProcess

    command: ["bash", "-lc", "~/.config/quickshell/scripts/getMemoryUsage.bash"]
    running: true

    stdout: StdioCollector {
      onStreamFinished: {
        const readMemoryUsage = this.text;
        const memoryUsageObject = JSON.parse(readMemoryUsage);

        const freeMemory = parseFloat(memoryUsageObject.freeMemory || 0);
        const totalMemory = parseFloat(memoryUsageObject.totalMemory || 0);
        const usedMemory = parseFloat(memoryUsageObject.usedMemory || 0);
        const memoryUsageValue = totalMemory - freeMemory;

        const freeSwap = parseFloat(memoryUsageObject.freeSwap || 0);
        const totalSwap = parseFloat(memoryUsageObject.totalSwap || 0);
        const usedSwap = parseFloat(memoryUsageObject.usedSwap || 0);

        memoryUsage.memoryUsage = memoryUsageValue;
        memoryUsage.freeMemory = freeMemory;
        memoryUsage.usedMemory = usedMemory;
        memoryUsage.totalMemory = totalMemory;
        memoryUsage.freeSwap = freeSwap;
        memoryUsage.usedSwap = usedSwap;
        memoryUsage.totalSwap = totalSwap;
      }
    }
  }

  Timer {
    interval: 1000
    running: true
    repeat: true
    onTriggered: memoryProcess.running = true
  }
}
