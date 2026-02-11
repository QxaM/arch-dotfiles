pragma Singleton

import QtQuick
import Quickshell

Singleton {
  id: popupManager

  property Popup currentPopup

  function toggle(popup) {
    if (!currentPopup) {
      popup.open();
      currentPopup = popup;
      return;
    }

    if (currentPopup !== popup) {
      currentPopup.close();
      popup.open();
      currentPopup = popup;
      return;
    }

      currentPopup.close();
      currentPopup = null;
  }
}
