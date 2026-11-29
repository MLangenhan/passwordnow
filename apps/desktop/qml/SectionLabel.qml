// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick

// Small uppercase heading above a section, e.g. "RECENTLY USED".
Text {
    textFormat: Text.PlainText
    color: Theme.colors.textMuted
    font.family: Theme.fonts.ui
    font.pixelSize: 12
    font.weight: Font.Medium
    font.capitalization: Font.AllUppercase
    font.letterSpacing: 1.2
    Accessible.role: Accessible.Heading
}