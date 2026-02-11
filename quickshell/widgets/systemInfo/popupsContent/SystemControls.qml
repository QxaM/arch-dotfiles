import QtQuick
import QtQuick.Layouts
import Quickshell
import "../../../components"
import "../../../styles"
import "../../../processes"

Column {
  id: systemControls

  anchors.left: parent.left
  anchors.right: parent.right
  anchors.margins: parent.padding ? parent.padding : Style.outerMargin

  spacing: Style.outerMargin

  Column {
    id: volumeControl

    width: parent.width

    spacing: Style.widgetMargin

    RowLayout {

      width: parent.width

      ColorizedIconImage {
        id: volumeIcon

        height: volumeControlCaption.height
        width: height

        sourceImage: Quickshell.iconPath('audio-volume-high')
      }

      Image {
        Layout.fillWidth: true
        Layout.horizontalStretchFactor: 1
        Layout.alignment: Qt.AlignLeft | Qt.AlignVCenter

        height: volumeControlCaption.implicitHeight

        Text {
          id: volumeControlCaption

          text: "Volume"
          font.pixelSize: Style.textNormal
          color: Style.textColor
        }
      }

      Text {
        id: volumeLevel

        text: SystemStatus.systemVolumePercentage + "%"
        font.pixelSize: Style.textNormal
        color: Style.textColor
      }
    }

    ControlSlider {
      id: volumeSlider

      sliderValue: SystemStatus.systemVolumePercentage

      onSliderMoved: newValue => SystemControl.setVolume(newValue / 100)
    }
  }

  Column {
    id: brightnessControl

    width: parent.width

    spacing: Style.widgetMargin

    RowLayout {

      width: parent.width

      ColorizedIconImage {
        id: brightnessIcon

        height: brightnessControlCaption.height
        width: height

        sourceImage: Quickshell.iconPath('display-brightness-high-symbolic')
      }

      Image {
        Layout.fillWidth: true
        Layout.horizontalStretchFactor: 1
        Layout.alignment: Qt.AlignLeft | Qt.AlignVCenter

        height: brightnessControlCaption.implicitHeight

        Text {
          id: brightnessControlCaption

          text: "Brightness"
          font.pixelSize: Style.textNormal
          color: Style.textColor
        }
      }

      Text {
        id: brightnessLevel

        text: SystemStatus.brightness + "%"
        font.pixelSize: Style.textNormal
        color: Style.textColor
      }
    }

    ControlSlider {
      id: brightnessControlSlider

      sliderValue: SystemStatus.brightness

      onSliderMoved: newValue => SystemControl.setBrightness(newValue)
    }
  }
}
