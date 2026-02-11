pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
  id: cpuUsage

  property real userCpu
  property real systemCpu
  property real ioWait
  property real idle
  property real cpuUsage
  property real tCtl
  property real tDie

  Process {
    id: cpuProcess

    command: ["bash", "-lc", "~/.config/quickshell/scripts/getCpuUsage.bash"]
    running: true

    stdout: StdioCollector {
      onStreamFinished: {
        const rawCpuUsage = this.text;
        const cpuUsageObject = JSON.parse(rawCpuUsage);

        cpuUsage.userCpu = cpuUsageObject.userCpu;
        cpuUsage.systemCpu = cpuUsageObject.systemCpu;
        cpuUsage.ioWait = cpuUsageObject.ioWait;
        cpuUsage.idle = cpuUsageObject.idle;
        cpuUsage.cpuUsage = cpuUsageObject.cpuUsage;
        cpuUsage.tCtl = cpuUsageObject.tCtl;
        cpuUsage.tDie = cpuUsageObject.tDie;
      }
    }
  }

  Timer {
    interval: 1000
    running: true
    repeat: true
    onTriggered: cpuProcess.running = true
  }
}
