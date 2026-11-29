// SPDX-License-Identifier: AGPL-3.0-or-later

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls

// The small security score in the header: 20 rising bars, the score and a label.
// Clicking it opens the security page.
AbstractButton {
    id: control

    property int score: 0

    hoverEnabled: true
    Accessible.name: qsTr("Security score %1 of 100").arg(score)

    contentItem: Row {
        spacing: 10

        Row {
            anchors.verticalCenter: parent.verticalCenter
            height: 12
            spacing: 2

            Repeater {
                model: 20

                delegate: Rectangle {
                    required property int index

                    anchors.bottom: parent.bottom
                    width: 3
                    height: 5 + Math.round(index / 19 * 7)
                    radius: 1
                    color: index < Math.round(control.score / 5)
                           ? Theme.scoreColor(control.score)
                           : Theme.colors.border
                }
            }
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: control.score
            textFormat: Text.PlainText
            color: Theme.colors.textPrimary
            font.family: Theme.fonts.ui
            font.pixelSize: 13
            font.weight: Font.DemiBold
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: qsTr("Security")
            textFormat: Text.PlainText
            color: control.hovered ? Theme.colors.textSecondary : Theme.colors.textMuted
            font.family: Theme.fonts.ui
            font.pixelSize: 12
        }
    }

    background: Item {}
}