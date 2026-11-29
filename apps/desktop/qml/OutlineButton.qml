// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick
import QtQuick.Controls

// A pill with an outline. For secondary actions next to text, e.g. "Copy" in the generator.
AbstractButton {
    id: control

    // Optional icon in front of the text, drawn in the accent colour.
    property string iconPath: ""

    implicitWidth: implicitContentWidth + leftPadding + rightPadding
    implicitHeight: 40
    leftPadding: iconPath === "" ? 18 : 14
    rightPadding: 18
    hoverEnabled: true
    Accessible.name: text

    contentItem: Row {
        spacing: 8

        LineIcon {
            anchors.verticalCenter: parent.verticalCenter
            visible: control.iconPath !== ""
            path: control.iconPath
            size: 15
            color: Theme.colors.accent
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: control.text
            textFormat: Text.PlainText
            color: Theme.colors.textPrimary
            font.family: Theme.fonts.ui
            font.pixelSize: 13
            font.weight: Font.Medium
        }
    }

    background: Rectangle {
        radius: height / 2
        color: control.hovered ? Theme.colors.surface : "transparent"
        border.width: 1
        border.color: Theme.colors.borderStrong

        Behavior on color {
            ColorAnimation { duration: Theme.motion.quick }
        }
    }
}