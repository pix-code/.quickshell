import Quickshell
import Quickshell.Wayland
import QtQuick
import Quickshell.Widgets
import qs.services.wallpaper

Variants {
  model: Quickshell.screens

  PanelWindow {
    id: panel
    property var modelData
    screen: modelData
    WlrLayershell.layer: WlrLayer.Background
    WlrLayershell.namespace: "wallpaper"
    exclusionMode: ExclusionMode.Ignore
    color: "transparent"

    anchors {
      top: true
      bottom: true
      left: true
      right: true
    }

    ClippingRectangle {
      radius: 20

      anchors {
        left: parent.left
        right: parent.right
        bottom: parent.bottom
        top: parent.top
        // leftMargin: 48
        // rightMargin: 48
        leftMargin: 48
        rightMargin: 48
    }

      Image {
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        source: Wallpaper.path
        //source: "/home/pix/docs/pictures/tokyonight.png"
      }
    }
  }
}
