import QtQuick
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.UPower
import Quickshell.Services.Pipewire
import Niri

// disk, temps, cpu, ram

Variants {
    model: Quickshell.screens

    PanelWindow {
        id: panel
        implicitHeight: 18
        color: "transparent"
        property var modelData
        screen: modelData
        mask: Region { item: panel }

        anchors {
            left: true
            right: true
            top: true
        }
        Rectangle {
            color: "#001a1b26"
            anchors.fill: parent

            Row {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                spacing: 9
                //spacing: 6

                Rectangle {
                    color: "transparent"
                    // width: 12
                    width: 9
                    height: parent.height
                }
                Row {
                    Rectangle {
                        color: "#ff6496"
                        MarginWrapperManager {
                            margin: 4
                        }
                        Text {
                            text: ""
                            color: "#1a1b26"
                            font.family: "JetBrainsMono Nerd Font"
                        }
                    }
                    Rectangle {
                        color: "#40ff6496"
                        MarginWrapperManager {
                            margin: 4
                        }
                        Text {
                            text: "tenshu"
                            color: "#ff6496"
                            font.family: "JetBrainsMono Nerd Font"
                        }
                    }
                }
                Row {
                    Niri {
                        id: niri
                        Component.onCompleted: connect()
                        onErrorOccurred: function (error) {
                            console.error("Error:", error);
                        }
                    }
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
                                    if (items.get(i).model.output == panel.screen.name) {
                                        numWorkspaces++;
                                    }
                                }
                                for (let i = 0; i < items.count; i++) {
                                    let item = items.get(i);
                                    item.inVisible = item.model.output == panel.screen.name && item.model.index != 1 && item.model.index != numWorkspaces; //) item.model.isFocused;  // last part doesnt work because it doesnt update often :/
                                }
                            }

                            delegate: Rectangle {
                                color: model.isFocused ? "#ff6496" : "#40ff6496"

                                MarginWrapperManager {
                                    margin: 4
                                }
                                Text {
                                    color: model.isFocused ? "#1a1b26" : "#ff6496"
                                    text: model.name || model.index - 1
                                }
                            }
                        }
                    }
                }
            }

            Row {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                spacing: 9
                // spacing: 6

                Row {
                    visible: !Pipewire.defaultAudioSink.audio.muted

                    PwObjectTracker {
                        objects: [Pipewire.defaultAudioSink]
                    }
                    Rectangle {
                        color: "#ff6496"

                        MarginWrapperManager {
                            margin: 4
                        }
                        Text {
                            text: "󰕾"
                            color: "#1a1b26"
                            font.family: "JetBrainsMono Nerd Font"
                        }
                    }
                    Rectangle {
                        color: "#40ff6496"

                        MarginWrapperManager {
                            margin: 4
                        }
                        Text {
                            text: parseInt(Pipewire.defaultAudioSink.audio.volume * 100)
                            font.family: "JetBrainsMono Nerd Font"
                            color: "#ff6496"
                        }
                    }
                }

                Row {
                    // visible: !(UPower.displayDevice.percentage > 0.8 && (UPower.displayDevice.state == UPowerDeviceState.Charging || UPower.displayDevice.state == UPowerDeviceState.PendingCharge))
                    visible: !(UPower.displayDevice.state == UPowerDeviceState.FullyCharged)
                    Component.onCompleted: {
                        console.error(UPower.displayDevice.state)
                    }
                    Rectangle {
                        color: "#ff6496"

                        MarginWrapperManager {
                            margin: 4
                        }
                        Text {
                            text: "󰁹"
                            color: "#1a1b26"
                            font.family: "JetBrainsMono Nerd Font"
                        }
                    }
                    Rectangle {
                        color: "#40ff6496"

                        MarginWrapperManager {
                            margin: 4
                        }

                        Text {
                            text: Math.round(UPower.displayDevice.percentage * 100) + "%"
                            font.family: "JetBrainsMono Nerd Font"
                            color: "#ff6496"
                        }
                    }
                }

                Row {
                    Rectangle {
                        color: "#ff6496"

                        MarginWrapperManager {
                            margin: 4
                        }
                        Text {
                            text: ""
                            color: "#1a1b26"
                            font.family: "JetBrainsMono Nerd Font"
                        }
                    }
                    Rectangle {
                        color: "#40ff6496"

                        SystemClock {
                            id: clock
                            precision: SystemClock.Minutes
                        }

                        readonly property string raw_time: {
                            Qt.formatDateTime(clock.date, "h:mm AP").slice();
                        }

                        MarginWrapperManager {
                            margin: 4
                        }

                        Text {
                            text: parent.raw_time.slice(0, parent.raw_time.length - 3)
                            font.family: "JetBrainsMono Nerd Font"
                            color: "#ff6496"
                        }
                    }
                }

                Rectangle {
                    color: "transparent"
                    // width: 12
                    width: 9
                    height: parent.height
                }
            }
        }
    }
}
