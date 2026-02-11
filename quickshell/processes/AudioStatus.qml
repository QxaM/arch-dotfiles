pragma Singleton

import Quickshell
import Quickshell.Services.Pipewire
import QtQuick

Singleton {
  id: audioStatus

  readonly property int volume: Math.round((Pipewire.defaultAudioSink?.audio.volume || 0) * 100)
  readonly property bool isMuted: Pipewire.defaultAudioSink?.audio.muted || false

  PwObjectTracker {
    objects: [Pipewire.defaultAudioSink]
  }
}
