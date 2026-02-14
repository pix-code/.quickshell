import Quickshell
import Quickshell.Wayland
import qs.services.colors

Variants {
  model: Quickshell.screens

  PanelWindow {
    id: panel
    property var modelData
    screen: modelData
    WlrLayershell.layer: WlrLayer.Background
    WlrLayershell.namespace: "overview"
    exclusionMode: ExclusionMode.Ignore
    // color: Colors.surface
    color: Colors.secondary_container

    anchors {
      top: true
      bottom: true
      left: true
      right: true
    }
  }
}
