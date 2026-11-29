// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick

// Stand-in for a page that isn't built yet. Shows only its title.
Item {
    id: root

    property string title

    Column {
        x: Theme.sizes.pageMargin
        spacing: 8

        Text {
            text: root.title
            textFormat: Text.PlainText
            color: Theme.colors.textPrimary
            font.family: Theme.fonts.ui
            font.pixelSize: 24
            font.weight: Font.DemiBold
        }

        Text {
            text: qsTr("This page follows in a later step.")
            textFormat: Text.PlainText
            color: Theme.colors.textMuted
            font.family: Theme.fonts.ui
            font.pixelSize: 14
        }
    }
}