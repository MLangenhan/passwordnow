// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick

// The top bar on every page: logo left; security, sync, search and "New" right.
Item {
    id: root

    property int score: 0

    signal securityRequested()
    signal searchRequested()
    signal newEntryRequested()

    implicitHeight: Theme.sizes.headerHeight

    Wordmark {
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
    }

    Row {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: 28

        SecurityIndicator {
            anchors.verticalCenter: parent.verticalCenter
            score: root.score
            onClicked: root.securityRequested()
        }

        Row {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 8

            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                width: 6
                height: 6
                radius: 3
                color: Theme.colors.accent
            }

            Text {
                text: qsTr("Synchronized")
                textFormat: Text.PlainText
                color: Theme.colors.textMuted
                font.family: Theme.fonts.ui
                font.pixelSize: 12
            }
        }

        Row {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 12

            IconButton {
                anchors.verticalCenter: parent.verticalCenter
                text: qsTr("Search (Ctrl+K)")
                iconPath: Icons.search
                iconColor: Theme.colors.accent
                onClicked: root.searchRequested()
            }

            AccentButton {
                anchors.verticalCenter: parent.verticalCenter
                text: qsTr("New")
                iconPath: Icons.plus
                onClicked: root.newEntryRequested()
            }
        }
    }
}