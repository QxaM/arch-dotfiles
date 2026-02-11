import QtQuick
import QtQuick.Layouts
import "../../styles"
import "../../components"
import "../../processes"

Item {
  id: mediaPlayer

  height: parent.height - Style.widgetMargin * 2
  implicitWidth: 210

  WidgetShadow {
    shadowable: background
  }

  Rectangle {
    id: background

    radius: parent.height / 2
    clip: true

    anchors.fill: parent

    color: Style.widgetBackground

    RowLayout {
      id: widgetLayout

      anchors.fill: parent
      spacing: 0

      RoundButtonWrapper {
        id: playButton
        Layout.alignment: Qt.AlignLeft | Qt.AlignVCenter
        Layout.fillHeight: true
        implicitWidth: height

        buttonText: MediaProcess.isPlaying ? "" : ""

        onClicked: {
          MediaProcess.togglePlaying();
        }
      }

      Item {
        Layout.maximumWidth: parent.width - playButton.width - background.radius
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.alignment: Qt.AlignLeft | Qt.AlignVCenter

        Marquee {
          id: marqueeText

          anchors.fill: parent

          content: Text {
            id: trackData
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter

            color: Style.textColor
            font.weight: Style.fontWeight

            text: {
              const trackArtist = MediaProcess.trackArtist;
              const trackTitle = MediaProcess.trackTitle;
              return `${trackArtist} - ${trackTitle}`;
            }
          }
        }

        WidgetMouseArea {
          anchors.fill: marqueeText
          onClicked: PopupManager.toggle(mediaPopup)
        }

        Popup {
          id: mediaPopup

          anchor: mediaPlayer

          content: Row {
            spacing: Style.betweenWidgetsSpacing

            MediaPlayerPopup {}
          }
        }
      }
    }
  }
}
