import QtQuick
import Quickshell
import Quickshell.Services.Pipewire
import qs.services.colors
import Quickshell.Wayland

Scope {
  id: root
  property bool showVolume: false

  PwObjectTracker {
    objects: [Pipewire.defaultAudioSink]
  }

  Connections {
    target: Pipewire.defaultAudioSink.audio

    function showVolume() {
      root.showVolume = true;
      hideTimer.restart();
    }

    function onVolumeChanged() {
      showVolume();
    }
    function onMutedChanged() {
      showVolume();
    }
  }

  Timer {
    id: hideTimer
    interval: 1500
    onTriggered: root.showVolume = false
  }

  LazyLoader {
    active: root.showVolume

    PanelWindow {
      margins.left: 8
      margins.right: 8
      implicitWidth: 500
      implicitHeight: 50
      exclusiveZone: 0
      WlrLayershell.layer: WlrLayer.Overlay
      mask: Region {}
      color: "transparent"

      Rectangle {
        anchors.fill: parent
        color: Colors.surface_container
        radius: 100

        Rectangle {
          anchors {
            fill: parent
            margins: 8
            leftMargin: 20
            rightMargin: 20
          }
          color: "transparent"

          Rectangle {
            id: filled
            implicitWidth: parent.width * Pipewire.defaultAudioSink.audio.volume
            radius: 8
            topRightRadius: 2
            bottomRightRadius: 2
            color: Pipewire.defaultAudioSink.audio.muted ? Colors.primary_container : Colors.primary

            anchors {
              left: parent.left
              top: parent.top
              bottom: parent.bottom
              topMargin: 4
              bottomMargin: 4
            }
          }
          Rectangle {
            id: partition
            implicitWidth: 4
            radius: 100
            color: Colors.primary

            anchors {
              left: filled.right
              top: parent.top
              bottom: parent.bottom
              leftMargin: 4
            }
          }
          Rectangle {
            id: unfilled
            radius: 8
            topLeftRadius: 2
            bottomLeftRadius: 2
            color: Colors.primary_container

            anchors {
              top: parent.top
              bottom: parent.bottom
              right: parent.right
              left: partition.right
              topMargin: 4
              bottomMargin: 4
              leftMargin: 4
            }
          }
        }
      }
    }
  }
}
