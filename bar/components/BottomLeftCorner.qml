import QtQuick
import QtQuick.Shapes
import qs.services.colors

Shape {
  // anchors.bottom: parent.bottom
  width: 20
  height: 20
  preferredRendererType: Shape.CurveRenderer

  ShapePath {
    fillColor: Colors.surface
    strokeColor: "transparent"
    startX: 0
    startY: 0

    PathLine {
      x: 0
      y: 0
    }
    PathArc {
      x: 20
      y: 20
      radiusX: 20
      radiusY: 20
      direction: PathArc.Counterclockwise
    }
    PathArc {
      x: 0
      y: 20
    }
  }
}
