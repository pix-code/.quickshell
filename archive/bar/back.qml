import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets

PanelWindow {
    id: panel
    color: "white"
    implicitHeight: 100
    // screen: 1

    anchors {
        left: true
        right: true
        top: true
    }

    Row {
        anchors.right: parent.right

        Rectangle {
            // anchors.verticalCenter: parent.verticalCenter
            color: "red"

            MarginWrapperManager {
                margin: 5
            }
            Text {
                text: ""
                font.family: "JetBrainsMono Nerd Font"
            }
        }
        Rectangle {
            color: "green"

            SystemClock {
                id: clock
                precision: SystemClock.Minutes
            }

            MarginWrapperManager {
                margin: 5
            }
            Text {
                text: Qt.formatDateTime(clock.date, "h:mm AP")
                font.family: "JetBrainsMono Nerd Font"
            }
        }
    }

    /*Rectangle {
        id: left
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        implicitWidth: 100
        color: "red"
    }

    Rectangle {
        id: center
        anchors.left: left.right
        anchors.right: right.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        color: "green"

        Text {
            text: "hi"
            anchors.centerIn: parent
        }
    }

    Rectangle {
        id: right
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        implicitWidth: 100
        color: "blue"

        Rectangle {
            anchors.top: right.top
            anchors.bottom: right.bottom

            Rectangle {
                id: clockIcon
                Text {
                }
            }
            Rectangle {
                id: clockText
                Text {
                    text: "hi"
                    anchors.left: clockIcon.left
                }
            }
        }
      }*/

    /*Rectangle {
        id: outerRect
        anchors.fill: parent

        RowLayout {
            id: left
            anchors.left: outerRect.left
            anchors.top: outerRect.top
            anchors.bottom: outerRect.bottom

            Text {
                text: "left"
            }
        }

        RowLayout {
            id: center
            // anchors.left: left.right
            // anchors.right: right.left
            // anchors.top: outerRect.top
            // anchors.bottom: outerRect.bottom
            anchors.verticalCenter: outerRect.verticalCenter
            anchors.left: left.left
            anchors.right: right.right

            Rectangle {
                Layout.minimumWidth: 100
                Layout.alignment: Qt.AlignCenter
                color: "red"

                Text {
                    anchors.centerIn: parent
                    text: "center"
                }
            }
        }

        RowLayout {
            id: right
            anchors.right: outerRect.right
            anchors.top: outerRect.top
            anchors.bottom: outerRect.bottom

            Rectangle {
                id: clock
                Layout.alignment: Qt.AlignRight
                color: "red"

                Rectangle {
                    id: clockIcon
                    anchors.left: clock.left
                    anchors.top: clock.top
                    anchors.bottom: clock.bottom
                    Text {
                        text: "I"
                    }
                }
                Rectangle {
                    id: clockText
                    anchors.left: clockIcon.left
                    anchors.top: clock.top
                    anchors.bottom: clock.bottom
                    Text {
                        text: "9:20"
                    }
                }
            }
        }
      }*/
}
