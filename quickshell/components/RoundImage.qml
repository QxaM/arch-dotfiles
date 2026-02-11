import QtQuick
import QtQuick.Effects

Item {
  id: roundImage

  required property url source

  Image {
    id: imageSource

    height: parent.height
    width: parent.height
    visible: false

    source: roundImage.source
  }

  MultiEffect {
    source: imageSource
    anchors.fill: imageSource
    maskEnabled: true
    maskSource: mask
    maskThresholdMin: 0.5
    maskSpreadAtMin: 1.0
  }

  Item {
    id: mask

    width: imageSource.width
    height: imageSource.height
    layer.enabled: true
    layer.smooth: true
    visible: false

    Rectangle {
      id: maskRectangle

      width: imageSource.width
      height: imageSource.height
      radius: width / 2
      color: Qt.rgba(0, 0, 0, 255)
    }
  }
}
