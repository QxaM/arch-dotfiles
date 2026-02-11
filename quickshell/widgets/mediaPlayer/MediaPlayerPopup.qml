import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../../components"
import "../../processes"
import "../../styles"

PopupContent {
  id: mediaPopup

  content: Row {
    anchors.centerIn: parent

    spacing: Style.albumDataMediaSpacing
    padding: Style.outerMargin

    RoundedCornersImage {
      id: trackAlbumCover

      anchors.verticalCenter: parent.verticalCenter

      imageHeight: Style.mediaCoverArtSize
      imageRadius: mediaPopup.radius
      imageFillMode: Image.PreserveAspectFit
      imageSource: MediaProcess.trackArtUrl
    }

    Column {
      id: trackData

      width: Style.mediaPopupSize

      anchors.verticalCenter: parent.verticalCenter

      spacing: Style.widgetMargin

      Marquee {
        width: parent.width
        implicitHeight: trackTitle.implicitHeight

        alignLeft: true

        content: Text {
          id: trackTitle

          verticalAlignment: Text.AlignVCenter

          text: MediaProcess.trackTitle
          color: Style.textColor
          font.pixelSize: Style.textNormal
          font.weight: Style.fontExtrabold
        }
      }

      Marquee {
        width: parent.width
        implicitHeight: trackArtist.implicitHeight

        alignLeft: true

        content: Text {
          id: trackArtist

          verticalAlignment: Text.AlignVCenter

          text: MediaProcess.trackArtist
          color: Style.textColor
          font.pixelSize: Style.textSmall
        }
      }

      Slider {
        id: trackPosition

        width: parent.width

        from: 0
        to: MediaProcess.trackLength
        value: MediaProcess.trackPosition

        onMoved: MediaProcess.setPosition(value)

        background: Rectangle {
          x: trackPosition.leftPadding
          y: trackPosition.topPadding + trackPosition.availableHeight / 2 - height / 2
          implicitWidth: trackPosition.width
          implicitHeight: Style.sliderSize
          width: trackPosition.availableWidth
          height: implicitHeight
          radius: Style.sliderSize / 2
          color: Style.surfaceOnWidget

          Rectangle {
            width: trackPosition.visualPosition * parent.width
            height: parent.height
            color: Style.accentColor
            radius: parent.radius
          }
        }

        handle: Rectangle {
          x: trackPosition.leftPadding + trackPosition.visualPosition * (trackPosition.availableWidth - width)
          y: trackPosition.topPadding + trackPosition.availableHeight / 2 - height / 2
          implicitWidth: Style.sliderHandleSize
          implicitHeight: Style.sliderHandleSize
          radius: Style.sliderHandleSize / 2
          color: trackPosition.pressed ? Qt.lighter(Style.textColor, 1.01) : Style.textColor
        }
      }

      RowLayout {
        id: mediaControls

        width: parent.width
        height: childrenRect.height

        Text {
          id: trackCurrentPosition
          Layout.fillHeight: true

          verticalAlignment: Text.AlignVCenter

          text: mediaControls.formatTime(MediaProcess.trackPosition)
          color: Style.textColor
          font.pixelSize: Style.textSmall
        }

        RowLayout {
          id: mediaControlButtons
          Layout.fillHeight: true
          Layout.fillWidth: true
          Layout.horizontalStretchFactor: 1
          Layout.alignment: Qt.AlignCenter

          ButtonWrapper {
            id: previousTrack
            buttonSize: parent.height
            font.pixelSize: Style.textNormal
            buttonText: ""
            disabled: !MediaProcess.canGoPrevious
            onButtonClicked: MediaProcess.goPrevious()
          }

          ButtonWrapper {
            id: togglePlay
            buttonSize: parent.height
            font.pixelSize: Style.textNormal
            buttonText: MediaProcess.isPlaying ? "" : ""
            onButtonClicked: MediaProcess.togglePlaying()
          }

          ButtonWrapper {
            id: nextTrack
            buttonSize: parent.height
            font.pixelSize: Style.textNormal
            buttonText: ""
            disabled: !MediaProcess.canGoNext
            onButtonClicked: MediaProcess.goNext()
          }
        }

        Text {
          id: trackLength

          Layout.fillHeight: true

          verticalAlignment: Text.AlignVCenter

          text: mediaControls.formatTime(MediaProcess.trackLength)
          color: Style.textColor
          font.pixelSize: Style.textSmall
        }

        function formatTime(seconds) {
          const trackPosition = seconds || 0;
          const trackHours = Math.trunc(trackPosition / 60 / 60);
          const trackMinutes = Math.trunc((trackPosition % (60 * 60)) / 60);
          const trackSeconds = Math.trunc(trackPosition % 60);

          return trackHours > 0 ? `${trackHours}:${trackMinutes.toString().padStart(2, "0")}:${trackSeconds.toString().padStart(2, "0")}` : `${trackMinutes.toString().padStart(2, "0")}:${trackSeconds.toString().padStart(2, "0")}`;
        }
      }
    }
  }
}
