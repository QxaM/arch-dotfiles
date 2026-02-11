import QtQuick
import "../../styles"

Rectangle {
  id: dayBackground

  required property var model
  required property int currentMonth
  required property int currentYear
  required property date selectedDay

  signal dateClicked(clickedDay: date, today: bool)

  readonly property int dayRadius: 3

  implicitWidth: dayText.implicitHeight
  implicitHeight: dayText.implicitHeight

  radius: dayRadius
  border.width: 1
  border.color: model.date.getTime() == selectedDay.getTime() ? Style.selectColor : "transparent"

  color: model.today ? Style.accentColor : "transparent"
  opacity: model.month === currentMonth ? 1 : 0.3

  Text {
    id: dayText

    anchors.fill: parent

    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter
    text: parent.model.day
    font.pixelSize: Style.textNormal
    color: parent.model.today ? Style.textOnAccent : Style.textColor
  }

  MouseArea {
    anchors.fill: parent
    cursorShape: Qt.PointingHandCursor
    onClicked: dayBackground.dateClicked(dayBackground.model.date, dayBackground.model.today)
  }
}
