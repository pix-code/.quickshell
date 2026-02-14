import QtQuick
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.UPower
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import QtQuick.Layouts
import Quickshell.Widgets
import Niri
import qs.services.colors
import "components"

/*
TODO:
- fix scuffed marginwrappermanagers
- compartmentalize components
*/

Variants {
  model: Quickshell.screens

  Scope {
    id: root
    property var modelData

    PanelWindow {
      id: background
      color: "transparent"
      screen: root.modelData
      exclusionMode: ExclusionMode.Ignore
      WlrLayershell.layer: WlrLayer.Bottom
      mask: Region {}
      width: 60

      anchors {
        top: true
        left: true
        bottom: true
      }

      Rectangle {
        anchors.fill: parent
        width: 40
        color: Colors.surface

        // Component.onCompleted: function() {
          // console.log("hi")
        // }
      }

      TopLeftCorner {
        anchors {
          top: parent.top
          left: parent.right
        }
      }
      BottomLeftCorner {
        anchors {
          left: parent.right
          bottom: parent.bottom
        }
      }
    }

    PanelWindow {
      id: bar
      color: "transparent"
      screen: root.modelData
      exclusionMode: ExclusionMode.Ignore
      property int strut: 40
      width: strut + 20
      mask: Region {}  // allow click through
      //visible: modelData.orientation != 1  // hide on vertical monitors
      WlrLayershell.layer: root.modelData.orientation != 1 ? WlrLayer.Top : WlrLayer.Bottom

      // Process {
        // command: ["niri msg --json event-stream"]
        // running: true
        // stdout: StdioCollector {
        // }
      // }

      anchors {
        bottom: true
        top: true
        left: true
      }

      ColumnLayout {
        anchors.fill: parent

        Row {
          Layout.alignment: Qt.AlignTop
          Column {
            Rectangle {
              // color: Colors.surface
              color: "transparent"
              bottomRightRadius: 100

              MarginWrapperManager {
                margin: 4
              }

              Column {
                spacing: 2

                Rectangle {
                  id: workspaces
                  color: Colors.surface_container
                  radius: 100
                  //visible: niri.workspaces.count > 3

                  Niri {
                    id: niri
                    Component.onCompleted: connect()
                    onErrorOccurred: function (error) {
                      console.error("Error:", error);
                    }
                  }

                  MarginWrapperManager {
                    margin: 8
                  }

                  Column {
                    spacing: 8

                    Repeater {
                      model: DelegateModel {
                        id: delegateModel
                        model: niri.workspaces
                        filterOnGroup: "visible"

                        groups: [
                          DelegateModelGroup {
                            name: "visible"
                            includeByDefault: false
                          }
                        ]

                        items.onChanged: {
                          let numWorkspaces = 0;
                          for (let i = 0; i < items.count; i++) {
                            if (items.get(i).model.output == bar.screen.name) {
                              numWorkspaces++;
                              items.get(i).inVisible = true;
                            }
                          }
                          for (let i = 0; i < items.count; i++) {
                            let item = items.get(i);
                            item.inVisible = item.model.output == bar.screen.name && item.model.index != 1 && item.model.index != numWorkspaces;
                          }
                        }

                        delegate: Rectangle {
                          radius: 100
                          implicitWidth: 16
                          implicitHeight: {
                            if (model.isFocused || model.isActive) {
                              return 32;
                            } else {
                              return 16;
                            }
                          }
                          color: {
                            if (model.isFocused) {
                              return Colors.primary;
                            } else {
                              return "#40" + Colors.inverse_surface.slice(1, 7);
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
            // TopLeftCorner {}
          }
          // TopLeftCorner {}
        }
        Row {
          Layout.alignment: Qt.AlignBottom
          Column {
            // BottomLeftCorner {}
            Rectangle {
              topRightRadius: 100
              // color: Colors.surface
              color: "transparent"

              MarginWrapperManager {
                margin: 4
              }

              Column {
                spacing: 2

                Component.onCompleted: {
                  children[0].topRightRadius = 100;
                  children[0].topLeftRadius = 100;
                  children[children.length - 1].bottomRightRadius = 100;
                  children[children.length - 1].bottomLeftRadius = 100;
                }

                Rectangle {
                  id: volume
                  property double percentage: parseInt(Pipewire.defaultAudioSink.audio.volume * 100)
                  property bool muted: Pipewire.defaultAudioSink.audio.muted

                  radius: 8
                  width: 32
                  color: Colors.surface_container
                  //visible: !volume.muted

                  MarginWrapperManager {
                    margin: 0
                    topMargin: 8
                    bottomMargin: 8
                  }

                  PwObjectTracker {
                    objects: [Pipewire.defaultAudioSink]
                  }

                  Text {
                    text: volume.muted ? "M" : volume.percentage
                    color: Colors.on_surface
                    horizontalAlignment: Text.AlignHCenter
                    font.family: "JetBrainsMono Nerd Font"
                    font.pointSize: 10
                  }
                }

                Rectangle {
                  id: battery
                  property double percentage: parseInt(UPower.displayDevice.percentage * 100)
                  //visible: UPower.displayDevice.state != UPowerDeviceState.FullyCharged
                  radius: 8
                  width: 32

                  MarginWrapperManager {
                    margin: 0
                    topMargin: 8
                    bottomMargin: 8
                  }

                  color: Colors.surface_container

                  /*color: {
                    if (UPower.displayDevice.state == UPowerDeviceState.Charging) {
                      return Colors.error;
                    } else {
                      return Colors.surface_container;
                    }
                  }*/

                  Text {
                    text: battery.percentage
                    color: Colors.on_surface
                    horizontalAlignment: Text.AlignHCenter
                    font.family: "JetBrainsMono Nerd Font"
                    font.pointSize: 10
                  }
                }

                Rectangle {
                  id: clock
                  color: Colors.surface_container
                  radius: 8
                  width: 32

                  MarginWrapperManager {
                    margin: 0
                    topMargin: 8
                    bottomMargin: 8
                  }

                  property string time: {
                    var hour = systemClock.hours % 12;
                    if (hour == 0) {
                      hour += 12;
                    }
                    var min = systemClock.minutes;

                    if (hour / 10 < 1) {
                      hour = "0" + hour;
                    }
                    if (min / 10 < 1) {
                      min = "0" + min;
                    }

                    return hour + "\n" + min;
                  }

                  SystemClock {
                    id: systemClock
                    precision: SystemClock.Minutes
                  }

                  Text {
                    text: clock.time
                    color: Colors.on_surface
                    horizontalAlignment: Text.AlignHCenter
                    font.family: "JetBrainsMono Nerd Font"
                    font.pointSize: 10
                  }
                }
              }
            }
          }
          // BottomLeftCorner {
            // anchors.bottom: parent.bottom
          // }
        }
      }
    }
  }
}
