// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick
import QtQuick.Controls

// A button that is only text, e.g. "Roll again" or the "All 148" link.
AbstractButton {
    id: control

    property color textColor: Theme.colors.textPrimary
    property int fontSize: 13

    implicitWidth: implicitContentWidth
    implicitHeight: 40
    hoverEnabled: true
    Accessible.name: text

    contentItem: Text {
        text: control.text
        textFormat: Text.PlainText
        color: control.hovered ? Qt.lighter(control.textColor, 1.25) : control.textColor
        font.family: Theme.fonts.ui
        font.pixelSize: control.fontSize
        font.weight: Font.Medium
        verticalAlignment: Text.AlignVCenter
    }

    background: Item {}
}