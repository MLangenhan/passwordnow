// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick
import QtQuick.Shapes

// Draws a line icon from SVG path data (see Icons.qml) at any size.
Item {
    id: root

    // SVG path data in a 24 × 24 coordinate system.
    property string path
    property color color: Theme.colors.textSecondary
    property real size: 17
    property real strokeWidth: 2

    implicitWidth: size
    implicitHeight: size
    Accessible.ignored: true

    Shape {
        width: 24
        height: 24
        // Draw in the 24 × 24 system of the path data, then scale to the wanted size.
        scale: root.size / 24
        transformOrigin: Item.TopLeft
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            strokeColor: root.color
            strokeWidth: root.strokeWidth
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin

            PathSvg { path: root.path }
        }
    }
}