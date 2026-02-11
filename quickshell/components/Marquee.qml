import QtQuick
import "../styles"

Item {
  id: marquee

  required property Text content
  property bool alignLeft: false

  property bool scrollNeeded
  readonly property real contentWidth: content.width
  property bool animationStarted: false
  property bool animationFinished: false

  clip: true

  onScrollNeededChanged: restart()
  onContentWidthChanged: {
    scrollNeeded = calculateScrollNeeded();
    restart();
  }
  onWidthChanged: {
    scrollNeeded = calculateScrollNeeded();
    restart();
  }

  Item {
    id: leftFade

    z: 10

    visible: marquee.scrollNeeded && marquee.animationStarted && !marquee.animationFinished
    width: Style.fadeSize
    anchors.left: parent.left
    anchors.top: parent.top
    anchors.bottom: parent.bottom
    clip: true

    Rectangle {
      anchors.centerIn: parent

      // Rotated for fade to work correctly
      width: parent.height
      height: parent.width
      rotation: -90

      transformOrigin: Item.Center
      gradient: Gradient {
        GradientStop {
          position: 0.0
          color: Style.widgetBackground
        }
        GradientStop {
          position: 1.0
          color: "transparent"
        }
      }
    }
  }

  Item {
    id: rightFade

    z: 10

    visible: marquee.scrollNeeded
    width: Style.fadeSize
    x: parent.width - Style.fadeSize
    anchors.top: parent.top
    anchors.bottom: parent.bottom
    clip: true

    Rectangle {
      anchors.centerIn: parent

      // Rotated for fade to work correctly
      width: parent.height
      height: parent.width
      rotation: -90

      transformOrigin: Item.Center
      gradient: Gradient {
        GradientStop {
          position: 1.0
          color: Style.widgetBackground
        }
        GradientStop {
          position: 0.0
          color: "transparent"
        }
      }
    }
  }

  ShaderEffectSource {
    id: marqueeText

    anchors.verticalCenter: parent.verticalCenter

    state: (marquee.scrollNeeded || marquee.alignLeft) ? "alignedLeft" : "centered"

    width: marquee.content.width
    height: marquee.content.height

    sourceItem: marquee.content

    transform: Translate {
      SequentialAnimation on x {
        id: scrollAnimation

        running: marquee.scrollNeeded
        loops: Style.animationLoops

        PauseAnimation {
          id: initialPause
          duration: Style.scrollPause
        }
        NumberAnimation {
          id: scrollLeft
          from: 0
          to: marquee.calculateAnimationWidth()
          duration: (marquee.content.width / Style.scrollSpeed) * 1000
        }
        PauseAnimation {
          duration: Style.scrollPause
        }
        NumberAnimation {
          from: marquee.calculateAnimationWidth()
          to: 0
          duration: (marquee.content.width / Style.scrollSpeed) * 1000
        }

        onStarted: {
          marquee.animationStarted = true;
          marquee.animationFinished = false;
        }
        onStopped: {
          marquee.animationStarted = false;
          marquee.animationFinished = true;
        }
        onFinished: {
          marquee.animationStarted = false;
          marquee.animationFinished = true;
        }
      }
    }

    states: [
      State {
        name: "centered"

        AnchorChanges {
          target: marqueeText
          anchors.horizontalCenter: marquee.horizontalCenter
          anchors.left: undefined
        }
      },
      State {
        name: "alignedLeft"

        AnchorChanges {
          target: marqueeText
          anchors.horizontalCenter: undefined
          anchors.left: marquee.left
        }
      }
    ]
  }

  function calculateScrollNeeded() {
    if (content.width == 0 || marquee.width == 0) {
      return false;
    }
    return content.width > marquee.width;
  }

  function calculateAnimationWidth() {
    return -(marquee.content.width - marquee.width + Style.widgetMargin * 2);
  }

  function restart() {
    marquee.animationStarted = false;
    marquee.animationFinished = false;
    scrollAnimation.complete();
    scrollAnimation.running = scrollNeeded;
  }
}
