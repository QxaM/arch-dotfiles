import QtQuick
import Quickshell
import "../processes"

Item {
  id: network

  readonly property url notConnected: Quickshell.iconPath("network-wired-offline-symbolic")
  readonly property url ethernetConnected: Quickshell.iconPath("network-wired-activated-symbolic")
  readonly property url wirelessSignalNone: Quickshell.iconPath("network-wireless-signal-none-symbolic")
  readonly property url wirelessSignalWeak: Quickshell.iconPath("network-wireless-signal-weak-symbolic")
  readonly property url wirelessSignalOk: Quickshell.iconPath("network-wireless-signal-ok-symbolic")
  readonly property url wirelessSignalGood: Quickshell.iconPath("network-wireless-signal-good-symbolic")
  readonly property url wirelessSignalExcellent: Quickshell.iconPath("network-wireless-signal-excellent-symbolic")

  ColorizedIconImage {
    id: networkStatus

    anchors.fill: parent

    sourceImage: network.findNetworkIcon()
  }

  function findNetworkIcon(): url {
    if (!NetworkConnection.isConnected) {
      return network.notConnected;
    }

    if (NetworkConnection.isEthernet) {
      return network.ethernetConnected;
    }

    if (NetworkConnection.isWireless) {
      return findNetworkStrengthIcon();
    }

    return network.notConnected;
  }

  function findNetworkStrengthIcon(): url {
    const signalRounded = Math.round(NetworkConnection.wirelessSignal / 25) * 25;
    switch (signalRounded) {
    case 0:
      return network.wirelessSignalNone;
    case 25:
      return network.wirelessSignalWeak;
    case 50:
      return network.wirelessSignalOk;
    case 75:
      return network.wirelessSignalGood;
    case 100:
      return network.wirelessSignalExcellent;
    }
  }
}
