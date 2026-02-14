import Quickshell
import Quickshell.Wayland
import QtQuick

Variants {
    model: Quickshell.screens
    PanelWindow {
        id: panel
        property var modelData
        screen: modelData
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.namespace: "reading-line"
        color: "#80000000"
        implicitHeight: 200
        mask: Region { item: panel }

        anchors {
            top: true
            left: true
            right: true
        }
    }
}
