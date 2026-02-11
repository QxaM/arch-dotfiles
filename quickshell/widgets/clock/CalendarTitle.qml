import QtQuick
import QtQuick.Layouts
import "../../styles"
import "../../components"

RowLayout {
  id: calendarTitle

  required property int month
  required property int year

  spacing: 0

  signal previousMonthClicked
  signal nextMonthClicked

  ButtonWrapper {
    buttonText: ""
    buttonSize: textWrapper.height

    Layout.alignment: Qt.AlignLeft

    onClicked: calendarTitle.previousMonthClicked()
  }

  Rectangle {
    id: textWrapper

    Layout.alignment: Qt.AlignCenter
    Layout.fillHeight: true
    Layout.fillWidth: true

    color: "transparent"

    Text {
      id: calendarTitleText

      anchors.fill: parent

      horizontalAlignment: Text.AlignHCenter
      verticalAlignment: Text.AlignVCenter

      color: Style.textColor
      font.pixelSize: Style.textLarge
      font.weight: Style.fontExtrabold

      text: Qt.formatDate(new Date(calendarTitle.year, calendarTitle.month), "MMMM yyyy")
    }
  }

  ButtonWrapper {
    buttonText: ""
    buttonSize: parent.height

    Layout.alignment: Qt.AlignRight

    onClicked: calendarTitle.nextMonthClicked()
  }
}
