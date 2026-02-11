import QtQuick
import "../styles"

Canvas {
  id: ring

  required property real actualUsage
  required property real maxUsage

  anchors.centerIn: parent
  antialiasing: true

  Component.onCompleted: requestPaint()

  onPaint: {
    const ctx = getContext("2d");
    ctx.reset();
    const width = ring.width;
    const height = ring.height;
    if (width <= 0 || height <= 0) {
      return;
    }

    const ringCenter = {
      x: height / 2,
      y: height / 2
    };

    const ringSpace = Math.PI / 4;
    const ringStart = -Math.PI - ringSpace;
    const ringEnd = ringSpace;
    const actualRingEnd = ringStart + (ringEnd - ringStart) * (actualUsage / maxUsage);
    const ringRadius = Math.max(0, Math.min(width, height) / 2 - (Style.lineStroke / 2));

    ctx.globalAlpha = 1.0;
    ctx.lineWidth = Style.lineStroke;
    ctx.lineCap = Style.lineEnding;
    ctx.strokeStyle = Style.surfaceOnWidget;
    ctx.arc(ringCenter.x, ringCenter.y, ringRadius, ringStart, ringEnd, false);
    ctx.stroke();

    ctx.beginPath();
    ctx.strokeStyle = Style.accentColor;
    ctx.arc(ringCenter.x, ringCenter.y, ringRadius, ringStart, actualRingEnd, false);
    ctx.stroke();
  }

  Behavior on actualUsage {
    NumberAnimation {
      id: ringAnimation
      easing.type: Easing.Linear
      duration: Style.ringSpeed
    }
  }

  Connections {
    target: ring

    function onActualUsageChanged() {
      ring.requestPaint();
    }
  }
}
