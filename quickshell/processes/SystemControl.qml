pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: systemControl

  readonly property string lockCommand: 'pidof hyprlock || hyprlock'
  readonly property string sleepCommand: 'systemctl suspend'
  readonly property string rebootCommand: 'systemctl reboot'
  readonly property string shutdownCommand: 'systemctl poweroff'

  function setVolume(newVolume) {
    SystemStatus.defaultAudioOutput.audio.volume = newVolume;
  }

  function setBrightness(newBrightness) {
    setBrightnessProcess.command = brightnessCommand(Math.trunc(newBrightness));
    run(setBrightnessProcess);
  }

  function lockScreen() {
    run(lock);
  }

  function suspendSystem() {
    run(sleep)
  }

  function rebootSystem() {
    run(reboot)
  }

  function shutdownSystem() {
    run(shutdown)
  }

  function run(process) {
    process.running = false;
    process.running = true;
  }

  function brightnessCommand(newBrightness) {
    return ["bash", "-lc", `brightnessctl-external ${newBrightness}`]
  }

  Process {
    id: setBrightnessProcess

    command: brightnessCommand(90)

    onExited: SystemStatus.refreshBrightness()
  }

  Process {
    id: lock

    command: ["bash", "-lc", lockCommand]
  }

  Process {
    id: sleep

    command: ["bash", "-lc", sleepCommand]
  }

  Process {
    id: reboot

    command: ["bash", "-lc", rebootCommand]
  }

  Process {
    id: shutdown

    command: ["bash", "-lc", shutdownCommand]
  }
}
