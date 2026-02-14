/*
TODO:
- System Tray
- Launcher
- Lockscreen
- Notifications
*/

import Quickshell
import Quickshell.Io
import qs.wallpaper
import qs.readingline
import qs.bar
import qs.overview
import qs.notification
import qs.volume
// import qs.osd

ShellRoot {
  id: root
  property bool wallpaper: true
  property bool readingLine: false
  property bool bar: true
  property bool overview: true
  property bool osd: true
  property bool notification: true
  property bool volume: true

  IpcHandler {
    target: "shell"
    function toggleWallpaper(): void {
      root.wallpaper = !root.wallpaper;
    }
    function toggleReadingLine(): void {
      root.readingLine = !root.readingLine;
    }
  }

  LazyLoader {
    active: root.wallpaper
    component: Wallpaper {}
  }

  LazyLoader {
    active: root.readingLine
    component: ReadingLine {}
  }

  LazyLoader {
    active: root.bar
    component: Bar {}
  }

  LazyLoader {
    active: root.overview
    component: Overview {}
  }

  LazyLoader {
    active: root.notification
    component: Notification {}
  }

  LazyLoader {
    active: root.volume
    component: Volume {}
  }

  // LazyLoader {
    // active: root.osd
    // component: Osd {}
  // }
}
