import Quickshell
import Quickshell.Wayland
import QtQuick

Variants {
  model: Quickshell.screens

  PanelWindow {
    id: panel
    property var modelData
    screen: modelData
    WlrLayershell.layer: WlrLayer.Background
    WlrLayershell.namespace: "wallpaper-blur"
    exclusionMode: ExclusionMode.Ignore

    anchors {
      top: true
      bottom: true
      left: true
      right: true
    }

    Image {
      anchors.fill: parent
      fillMode: Image.PreserveAspectCrop
      source: "tokyonight-blur.png"
    }
  }
}
