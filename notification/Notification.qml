import QtQuick
import Quickshell.Services.Notifications

NotificationServer {
  id: server

  onNotification: n => {
    console.log("hello!!")
  }
}
