pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../../styles"

Rectangle {
  id: calendar

  readonly property int calendarSpacing: Spacing.space4

  implicitWidth: calendarColumn.implicitWidth + Style.outerMargin + Style.contentPanelPadding
  implicitHeight: calendarColumn.implicitHeight + Style.contentPanelPadding

  color: Style.widgetBackground
  radius: Style.radius - Style.panelPadding / 2

  function reset() {
    grid.month = new Date().getMonth();
    grid.year = new Date().getFullYear();
  }

  ColumnLayout {
    id: calendarColumn

    anchors.centerIn: parent
    anchors.verticalCenterOffset: -Style.widgetMargin
    spacing: 0

    CalendarTitle {
      Layout.fillWidth: true
      Layout.fillHeight: true
      Layout.alignment: Qt.AlignCenter
      Layout.margins: Style.widgetMargin

      month: grid.month
      year: grid.year

      onPreviousMonthClicked: {
        let previousMonth = grid.month - 1;
        let previousYear = grid.year;

        if (previousMonth < 0) {
          previousMonth = (12 + previousMonth) % 12;
          previousYear--;
        }

        grid.month = previousMonth;
        grid.year = previousYear;
      }

      onNextMonthClicked: {
        let nextMonth = grid.month + 1;
        let nextYear = grid.year;

        if (nextMonth >= 12) {
          nextMonth %= 12;
          nextYear++;
        }

        grid.month = nextMonth;
        grid.year = nextYear;
      }
    }

    DayOfWeekRow {
      id: dayOfWeekRow

      Layout.fillWidth: true
      Layout.alignment: Qt.AlignHCenter

      locale: grid.locale
      spacing: calendar.calendarSpacing

      delegate: Text {
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter

        text: shortName
        font: dayOfWeekRow.font
        color: Style.textColor

        required property string shortName
      }
    }

    MonthGrid {
      id: grid

      Layout.fillWidth: true
      Layout.alignment: Qt.AlignHCenter

      locale: Qt.locale()
      spacing: calendar.calendarSpacing

      month: new Date().getMonth()
      year: new Date().getFullYear()

      property date selectedDay: new Date(Date.UTC(0))

      delegate: CalendarDay {
        id: calendarDay

        selectedDay: grid.selectedDay
        currentMonth: grid.month
        currentYear: grid.year

        onDateClicked: (clickedDay, today) => {
          if (today || selectedDay.getTime() === clickedDay.getTime()) {
            grid.selectedDay = new Date(Date.UTC(0));
            return;
          }

          grid.selectedDay = clickedDay;
          grid.month = grid.selectedDay.getMonth();
          grid.year = grid.selectedDay.getFullYear();
        }
      }
    }
  }
}
