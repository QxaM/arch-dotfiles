import QtQuick
import "../../components"
import "../../styles"

Item {
  id: clockWidget

  height: parent.height - Style.widgetMargin * 2
  implicitWidth: clockText.implicitWidth + clock.radius

  WidgetShadow {
    shadowable: clock
  }

  Rectangle {
    id: clock

    radius: parent.height / 2

    anchors.centerIn: parent
    anchors.fill: parent

    color: Style.widgetBackground

    Text {
      id: clockText

      anchors.centerIn: parent
      anchors.verticalCenterOffset: Style.textVerticalOffset

      color: Style.textColor
      font.weight: Style.fontWeight

      text: SystemTimeReader.time
    }
  }

  WidgetMouseArea {
    anchors.fill: parent
    onPressed: PopupManager.toggle(calendarPopup)
  }

  Popup {
    id: calendarPopup

    anchor: clockWidget

    content: Row {
      spacing: Style.betweenWidgetsSpacing

      Calendar {
        id: calendar
      }
      Weather {}
    }

    onClosed: {
      calendar.reset();
    }
  }
}
