import QtQuick
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.UPower
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import QtQuick.Layouts
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import QtQuick.Shapes
import Niri

Variants {
    model: Quickshell.screens

    PanelWindow {
        id: widgets
        color: "transparent"
        property var modelData
        screen: modelData

        WlrLayershell.layer: WlrLayer.Background
        WlrLayershell.namespace: "wallpaper-blur"
        exclusionMode: ExclusionMode.Ignore

        anchors {
            right: true
            bottom: true
            top: true
            left: true
        }

        Rectangle {
            anchors.left: parent.left
            anchors.top: parent.top
            color: "transparent"
            MarginWrapperManager {
                leftMargin: 16
            }
            Column {
                spacing: 8
                Rectangle {
                    id: clock
                    SystemClock {
                        id: systemClock
                        precision: SystemClock.Minutes
                    }
                    property string raw_time: Qt.formatDateTime(systemClock.date, "h:mm ap").slice()
                    property string date: Qt.formatDateTime(systemClock.date, "MM-dd-yy")
                    MarginWrapperManager {
                        margin: 0
                    }
                    color: "transparent"
                    anchors.left: parent.left
                    anchors.right: parent.right

                    RowLayout {
                        spacing: 8
                        Rectangle {
                            color: "#ff6496"
                            Layout.fillWidth: true
                            MarginWrapperManager {
                                margin: 0
                            }
                            Text {
                                color: "#1a1b26"
                                text: clock.date
                                font.family: "JetBrainsMono Nerd Font"
                                font.pointSize: 12
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                        Rectangle {
                            color: "#ff6496"
                            Layout.alignment: Qt.AlignRight
                            Layout.fillWidth: true
                            MarginWrapperManager {
                                margin: 0
                            }
                            Text {
                                color: "#1a1b26"
                                text: clock.raw_time
                                font.family: "JetBrainsMono Nerd Font"
                                font.pointSize: 12
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                    }
                }
                Row {
                    id: volume
                    PwObjectTracker {
                        objects: [Pipewire.defaultAudioSink]
                    }
                    property var vol: Pipewire.defaultAudioSink?.audio.volume
                    visible: !Pipewire.defaultAudioSink?.audio.muted
                    Rectangle {
                        color: "transparent"
                        MarginWrapperManager {
                            rightMargin: 10
                        }
                        Text {
                            font.family: "JetBrainsMono Nerd Font"
                            font.pointSize: 12
                            color: "#ff6496"
                            text: "vol:"
                        }
                    }
                    Rectangle {
                        color: "transparent"
                        border.color: "#ff6496"
                        border.width: 1
                        MarginWrapperManager {
                            margin: 0
                        }
                        Row {
                            Rectangle {
                                id: filled
                                color: "#ff6496"
                                implicitHeight: 22
                                width: volume.vol * 200
                            }
                            Rectangle {
                                color: "#40ff6496"
                                implicitHeight: 22
                                width: 200 - volume.vol * 200
                            }
                        }
                    }
                }
                Row {
                    id: battery
                    property double percentage: UPower.displayDevice.percentage
                    property UPowerDeviceState state: UPower.displayDevice.state
                    visible: !(state == UPowerDeviceState.FullyCharged)
                    Rectangle {
                        color: "transparent"
                        MarginWrapperManager {
                            rightMargin: 10
                        }
                        Text {
                            font.family: "JetBrainsMono Nerd Font"
                            font.pointSize: 12
                            color: "#ff6496"
                            text: "bat:"
                        }
                    }
                    Rectangle {
                        color: "transparent"
                        border.color: "#ff6496"
                        border.width: 1
                        MarginWrapperManager {
                            margin: 0
                        }
                        Row {
                            Rectangle {
                                color: "#ff6496"
                                implicitHeight: 22
                                implicitWidth: battery.percentage * 200
                            }
                            Rectangle {
                                color: "#40ff6496"
                                implicitHeight: 22
                                implicitWidth: 200 - battery.percentage * 200
                            }
                        }
                    }
                }
            }
        }
    }
}
