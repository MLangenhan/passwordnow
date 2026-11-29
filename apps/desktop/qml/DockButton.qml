// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick
import QtQuick.Controls

// One item in the dock. Inactive: icon only. Active: lime pill with icon and label.
AbstractButton {
    id: control

    property string iconPath
    property bool active: false

    implicitWidth: implicitContentWidth + leftPadding + rightPadding
    implicitHeight: 40
    leftPadding: 13
    rightPadding: 13
    hoverEnabled: true
    Accessible.name: text

    ToolTip.visible: hovered && !active
    ToolTip.text: text
    ToolTip.delay: 600

    contentItem: Row {
        spacing: 8

        LineIcon {
            anchors.verticalCenter: parent.verticalCenter
            path: control.iconPath
            size: 17
            color: control.active ? Theme.colors.textOnAccent
                 : control.hovered ? Theme.colors.textPrimary
                 : Theme.colors.textSecondary
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            visible: control.active
            text: control.text
            textFormat: Text.PlainText
            color: Theme.colors.textOnAccent
            font.family: Theme.fonts.ui
            font.pixelSize: 13
            font.weight: Font.DemiBold
        }
    }

    background: Rectangle {
        radius: height / 2
        color: control.active ? Theme.colors.accent : "transparent"

        Behavior on color {
            ColorAnimation { duration: Theme.motion.quick }
        }
    }
}