import QtQuick
import Quickshell
import "../processes"
import "../components"

Item {
  id: audioVolume

  property int horizontalAlignment: Text.AlignHCenter

  readonly property url volumeMuted: Quickshell.iconPath("volume-level-muted")
  readonly property url volumeOff: Quickshell.iconPath("volume-level-none")
  readonly property url volumeLow: Quickshell.iconPath("volume-level-low")
  readonly property url volumeMedium: Quickshell.iconPath("volume-level-medium")
  readonly property url volumeHigh: Quickshell.iconPath("volume-level-high")

  ColorizedIconImage {
    id: audioVolumeIcon

    anchors.fill: parent

    sourceImage: audioVolume.getVolumeIcon()
  }

  function getVolumeIcon(): url {
    if (AudioStatus.isMuted) {
      return audioVolume.volumeMuted;
    }

    if (AudioStatus.volume === 0) {
      return audioVolume.volumeOff;
    }

    const volumeRounded = Math.round(AudioStatus.volume / 50) * 50;

    switch (volumeRounded) {
    case 0:
      return audioVolume.volumeLow;
    case 50:
      return audioVolume.volumeMedium;
    case 100:
      return audioVolume.volumeHigh;
    }
  }
}
