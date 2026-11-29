// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick
import QtQuick.Controls

// The filled lime pill. Use it only for the one main action of a view.
AbstractButton {
    id: control

    // Optional icon in front of the text (path data from Icons.qml).
    property string iconPath: ""
    property int fontSize: 13

    implicitWidth: implicitContentWidth + leftPadding + rightPadding
    implicitHeight: 36
    leftPadding: iconPath === "" ? 18 : 13
    rightPadding: 18
    hoverEnabled: true
    Accessible.name: text

    contentItem: Row {
        spacing: 6

        LineIcon {
            anchors.verticalCenter: parent.verticalCenter
            visible: control.iconPath !== ""
            path: control.iconPath
            size: 14
            strokeWidth: 2.6
            color: Theme.colors.textOnAccent
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: control.text
            textFormat: Text.PlainText
            color: Theme.colors.textOnAccent
            font.family: Theme.fonts.ui
            font.pixelSize: control.fontSize
            font.weight: Font.DemiBold
        }
    }

    background: Rectangle {
        radius: height / 2
        color: control.down ? Theme.colors.accentPressed
             : control.hovered ? Theme.colors.accentHover
             : Theme.colors.accent

        Behavior on color {
            ColorAnimation { duration: Theme.motion.quick }
        }
    }
}