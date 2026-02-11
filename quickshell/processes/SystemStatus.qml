pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire
import Quickshell.Services.SystemTray

Singleton {
  id: systemStatus

  property string username
  property string uptime
  property PwNode defaultAudioOutput: Pipewire.defaultAudioSink
  property real systemVolumePercentage: {
    const outputVolume = defaultAudioOutput?.audio.volume || 0;
    const volumePercentage = outputVolume * 100;
    return Math.round(volumePercentage);
  }
  property int brightness
  property int trayElementCount: SystemTray.items.values.length
  property list<SystemTrayItem> tray: SystemTray.items.values

  function refreshBrightness() {
    brightnessProcess.running = false;
    brightnessProcess.running = true;
  }

  Process {
    id: systemStatusProcess

    command: ["bash", "-lc", "uptime -p"]
    running: true

    stdout: StdioCollector {
      onStreamFinished: {
        const rawUptime = this.text;
        systemStatus.uptime = rawUptime.trim();
      }
    }
  }

  Process {
    id: usernameProcess

    command: ["bash", "-lc", "echo $USER"]
    running: true

    stdout: StdioCollector {
      onStreamFinished: {
        const rawUsername = this.text;
        systemStatus.username = rawUsername.trim();
      }
    }
  }

  Process {
    id: brightnessProcess

    command: ["bash", "-lc", "brightnessctl-external -g"]
    running: true

    stdout: StdioCollector {
      onStreamFinished: {
        const rawBrightness = this.text;
        const brightnessTable = rawBrightness.split('\n').filter(Boolean).filter(String);
        const brightness = brightnessTable.find(value => value.match(/B \d+/));
        const brightnessValue = brightness.match(/B (\d+)/)[1];
        systemStatus.brightness = parseInt(brightnessValue, 10);
      }
    }
  }

  Timer {
    interval: 60000
    running: true
    repeat: true
    onTriggered: systemStatusProcess.running = true
  }
}
