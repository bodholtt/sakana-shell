import QtQuick
import QtQuick.Shapes

Shape {
    id: arrow

    property string direction: "right"     // left | right
    property color color: "white"

    // even sizes, so it centers on whole pixels
    width: 4
    height: 8
    preferredRendererType: Shape.CurveRenderer

    ShapePath {
        fillColor: arrow.color
        strokeColor: "transparent"
        PathPolyline {
            path: arrow.direction === "left"
                ? [Qt.point(arrow.width, 0), Qt.point(arrow.width, arrow.height), Qt.point(0, arrow.height / 2)]
                : [Qt.point(0, 0), Qt.point(0, arrow.height), Qt.point(arrow.width, arrow.height / 2)]
        }
    }
}