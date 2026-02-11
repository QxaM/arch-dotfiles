import QtQuick
import "./popupsContent"
import "../../components"
import "../../styles"

PopupContent {
  id: systemInfoPopup

  content: Column {

    anchors.centerIn: parent

    spacing: Style.outerMargin
    padding: Style.outerMargin

    UserInfoData {
      id: userInfoData
      imageRadius: systemInfoPopup.radius
    }

    Separator {}

    SystemControls {}

    Separator {}

    PowerControls {
      width: userInfoData.width
    }
  }
}
