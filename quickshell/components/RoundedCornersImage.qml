import QtQuick
import QtQuick.Effects

Item {
  id: wrapper

  property alias imageHeight: sourceImage.height
  property alias imageWidth: sourceImage.width
  property alias imageFillMode: sourceImage.fillMode
  property alias imageSource: sourceImage.source

  property real imageRadius

  implicitWidth: sourceImage.implicitWidth
  implicitHeight: sourceImage.height

  Image {
    id: sourceImage

    visible: false
  }

  MultiEffect {
    source: sourceImage
    anchors.fill: sourceImage
    maskEnabled: true
    maskSource: mask
    maskThresholdMin: 0.5
    maskSpreadAtMin: 1.0
  }

  Item {
    id: mask

    width: sourceImage.width
    height: sourceImage.height
    layer.enabled: true
    layer.smooth: true
    visible: false

    Rectangle {
      id: maskRectangle

      width: sourceImage.width
      height: sourceImage.height
      radius: wrapper.imageRadius
      color: Qt.rgba(0, 0, 0, 255)
    }
  }
}
