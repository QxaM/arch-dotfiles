import QtQuick
import Quickshell
import "../../../components"
import "../../../styles"
import "../../../processes"

Row {
  id: userInfo

  property real imageRadius: 0

  spacing: Style.outerMargin
  bottomPadding: Style.outerMargin
  width: childrenRect.width

  RoundedCornersImage {
    id: trackAlbumCover

    anchors.verticalCenter: parent.verticalCenter

    imageHeight: Style.mediaCoverArtSize
    imageRadius: userInfo.imageRadius
    imageFillMode: Image.PreserveAspectFit
    imageSource: SystemStatus.username ? Qt.resolvedUrl('/home/' + SystemStatus.username + '/.face') : Quickshell.iconPath('image-missing')
  }

  Column {
    id: userInfoText

    spacing: Style.widgetMargin

    anchors.top: parent.top
    width: Style.systemUptimeSize

    Text {
      id: welcomeMessage

      verticalAlignment: Text.AlignVCenter

      color: Style.accentColor
      font.pixelSize: Style.textLarge
      font.weight: Style.fontExtrabold
      text: "Hello, " + SystemStatus.username
    }

    Row {
      id: uptimeInfo
      spacing: Style.widgetMargin

      ColorizedIconImage {
        id: archIcon

        anchors.verticalCenter: parent.verticalCenter
        height: uptime.height - Style.widgetMargin
        width: height

        colorizationColor: Style.accentColor
        colorizationBrightness: 0.5
        sourceImage: Qt.resolvedUrl("../../../assets/archlinux.svg")
      }

      Text {
        id: uptime

        verticalAlignment: Text.AlignVCenter

        color: Style.textColor
        text: SystemStatus.uptime
      }
    }
  }
}
