pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
  id: networkStatus

  property bool isConnected: false;
  property bool isWireless: false;
  property bool isEthernet: false;
  property int wirelessSignal: 0;

  Process {
    id: networkProcess

    running: true
    command: ["nmcli", "-t", "-f", "DEVICE,TYPE,STATE,CONNECTION", "d"]

    stdout: StdioCollector {
      onStreamFinished: {
        const newtorkDevicesRaw = this.text;
        const networkDevicesRawList = newtorkDevicesRaw.trim().split('\n').filter(Boolean);
        const networkDevices = networkDevicesRawList
          .map(rawDevice => {
            const deviceData = rawDevice.split(':');
            return {
              name: deviceData[0],
              type: deviceData[1],
              state: deviceData[2],
              connection: deviceData[3],
            }
          }).
          filter(device => device.type === 'ethernet' || device.type === 'wifi');

        networkStatus.isConnected = networkDevices.some(device => device.state === 'connected');
        networkStatus.isWireless = networkDevices.some(device => device.type === 'wifi' && device.state === 'connected');
        networkStatus.isEthernet = networkDevices.some(device => device.type === 'ethernet' && device.state === 'connected');
      }
    }
  }

  Process {
    id: wirelessSignal

    running: networkStatus.isConnected && networkStatus.isWireless
    command: ["nmcli", "-t", "-f", "SSID,SIGNAL,SECURITY", "d", "w"]

    stdout: StdioCollector {
      onStreamFinished: {
        const networkSignalRaw = this.text;
        const networkSignalRawList = networkSignalRaw.trim().split('\n').filter(Boolean);
        const networkSignals = networkSignalRawList
          .map(rawSignal => {
            const signalData = rawSignal.split(':');
            return {
              id: signalData[0],
              signal: parseInt(signalData[1]),
              security: signalData[2] !== '',
            }
          });

          networkStatus.wirelessSignal = networkSignals.sort((signal1, signal2) => signa2 - signal1)[0]?.signal || 0;
      }
    }
  }

  Timer {
    interval: 1000
    running: true
    repeat: true
    onTriggered: networkProcess.running = true
  }

  Timer {
    interval: 1000
    running: networkStatus.isConnected && networkStatus.isWireless
    repeat: true
    onTriggered: wirelessSignal.running = true
  }
}
