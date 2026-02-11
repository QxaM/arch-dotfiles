import QtQuick
import QtQuick.Layouts
import "../../styles"

RowLayout {
  id: barLayout
  anchors.fill: parent
  spacing: 0

  anchors.leftMargin: Style.outerMargin
  anchors.rightMargin: Style.outerMargin

  property Item leftCluster
  property Item centerCluster
  property Item rightCluster

  RowLayout {
    id: leftItem
    Layout.fillHeight: true
    implicitWidth: leftClusterWrapper.implicitWidth
    Layout.alignment: Qt.AlignVCenter

    Item {
      id: leftClusterWrapper
      implicitWidth: barLayout.leftCluster.implicitWidth
      Layout.fillHeight: true

      children: [barLayout.leftCluster]
    }
  }

  RowLayout {
    id: centerItem
    Layout.fillHeight: true
    Layout.horizontalStretchFactor: 1
    Layout.leftMargin: barLayout.rightCluster.implicitWidth
    Layout.rightMargin: barLayout.leftCluster.implicitWidth
    Layout.alignment: Qt.AlignCenter

    Item {
      id: centerClusterWrapper
      implicitWidth: barLayout.centerCluster.implicitWidth
      Layout.fillHeight: true

      children: [barLayout.centerCluster]
    }
  }

  RowLayout {
    id: rightItem
    Layout.fillHeight: true
    Layout.alignment: Qt.AlignVCenter

    Item {
      id: rightClusterWrapper
      implicitWidth: barLayout.rightCluster.implicitWidth
      Layout.fillHeight: true

      children: [barLayout.rightCluster]
    }
  }
}
