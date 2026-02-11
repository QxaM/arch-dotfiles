pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
  id: gpuUsage

  property real gpuUsage
  property real gpuRamUsage
  property real gpuTemperature
  property real gpuPower
  property real gpuFanSpeed

  Process {
    id: gpuProcess

    command: ["bash", "-lc", "~/.config/quickshell/scripts/getGpuUsage.bash"]
    running: true

    stdout: StdioCollector {
      onStreamFinished: {
        const rawGpuData = this.text;
        const gpuData = JSON.parse(rawGpuData);

        gpuUsage.gpuUsage = gpuData.gpuUsage;
        gpuUsage.gpuRamUsage = gpuData.gpuRamUsage;
        gpuUsage.gpuTemperature = gpuData.gpuTemperature;
        gpuUsage.gpuPower = gpuData.gpuPower;
        gpuUsage.gpuFanSpeed = gpuData.gpuFanSpeed;
      }
    }
  }

  Timer {
    interval: 1000
    running: true
    repeat: true
    onTriggered: gpuProcess.running = true
  }
}
