// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick

// The "PasswordNow_" logo: white name, lime underscore.
Row {
    id: root

    property int fontSize: 16

    Accessible.role: Accessible.StaticText
    Accessible.name: "PasswordNow"

    Text {
        text: "PasswordNow"
        textFormat: Text.PlainText
        color: Theme.colors.textPrimary
        font.family: Theme.fonts.ui
        font.pixelSize: root.fontSize
        font.weight: Font.Bold
        font.letterSpacing: -0.3
    }

    Text {
        text: "_"
        textFormat: Text.PlainText
        color: Theme.colors.accent
        font.family: Theme.fonts.ui
        font.pixelSize: root.fontSize
        font.weight: Font.Bold
    }
}