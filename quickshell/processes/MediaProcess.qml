pragma Singleton

import Quickshell
import Quickshell.Services.Mpris
import QtQuick

Singleton {
  id: mediaProcess

  readonly property url defaultAlbumCover: Quickshell.iconPath("media-album-cover")

  readonly property list<MprisPlayer> players: Mpris.players.values.filter(player => player.identity.toLowerCase() !== 'chromium')
  readonly property MprisPlayer activePlayer: {
    if (players.length <= 0) {
      return null;
    }

    return players.slice(-1).find(player => player.isPlaying) || players[players.length - 1];
  }
  readonly property bool isPlaying: !!activePlayer?.isPlaying
  readonly property bool canGoPrevious: !!activePlayer?.canGoPrevious
  readonly property bool canGoNext: !!activePlayer?.canGoNext
  readonly property string trackArtist: activePlayer?.trackArtist || activePlayer?.trackAlbum || "No artist"
  readonly property string trackTitle: activePlayer?.trackTitle || "No title"
  readonly property url trackArtUrl: activePlayer?.trackArtUrl || defaultAlbumCover
  readonly property real trackLength: activePlayer?.length || 0
  readonly property real trackPosition: activePlayer?.position || 0

  function togglePlaying() {
    if (!activePlayer) {
      return;
    }

    activePlayer.togglePlaying();
  }

  function goNext() {
    if (!activePlayer) {
      return;
    }
    if (!canGoNext) {
      return;
    }
    activePlayer.next();
  }

  function goPrevious() {
    if (!activePlayer) {
      return;
    }
    if (!canGoPrevious) {
      return;
    }
    activePlayer.previous();
  }

  function setPosition(newPosition) {
    if (!activePlayer) {
      return;
    }
    if (!(activePlayer.canSeek && activePlayer.positionSupported)) {
      return;
    }
    activePlayer.position = newPosition;
  }

  FrameAnimation {
    running: mediaProcess.isPlaying
    onTriggered: mediaProcess.activePlayer?.positionChanged()
  }
}
