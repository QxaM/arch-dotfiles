pragma Singleton

import Quickshell
import QtQuick
import "../styles"

Singleton {
  id: time

  readonly property string time: {
    Qt.formatDateTime(clock.date, Style.dateTimeFormat);
  }

  SystemClock {
    id: clock
    precision: SystemClock.Seconds
  }
}
