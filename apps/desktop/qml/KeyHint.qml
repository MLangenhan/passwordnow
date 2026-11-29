// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick

// A keyboard shortcut hint: the keys in a small frame, then what they do.
Row {
    id: root

    property string keys
    property string label

    spacing: 8

    Rectangle {
        anchors.verticalCenter: parent.verticalCenter
        width: keyText.implicitWidth + 10
        height: keyText.implicitHeight + 2
        radius: 4
        color: "transparent"
        border.width: 1
        border.color: Theme.colors.border

        Text {
            id: keyText

            anchors.centerIn: parent
            text: root.keys
            textFormat: Text.PlainText
            color: Theme.colors.textSecondary
            font.family: Theme.fonts.mono
            font.pixelSize: 11
        }
    }

    Text {
        anchors.verticalCenter: parent.verticalCenter
        text: root.label
        textFormat: Text.PlainText
        color: Theme.colors.textMuted
        font.family: Theme.fonts.ui
        font.pixelSize: 12
    }
}