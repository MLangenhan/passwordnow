// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick

// The frame around every page while the vault is unlocked:
// header at the top, page content in the middle, status, dock and shortcuts at the bottom.
Item {
    id: root

    // Key of the page that is shown right now.
    property string currentPage: "start"

    signal lockRequested()

    readonly property var pageTitles: ({
        start: qsTr("Start"),
        entries: qsTr("All entries"),
        favorites: qsTr("Favorites"),
        generator: qsTr("Generator"),
        security: qsTr("Security"),
        settings: qsTr("Settings")
    })

    Shortcut {
        sequence: "Ctrl+L"
        onActivated: root.lockRequested()
    }

    Header {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: Theme.sizes.pageMargin
        anchors.rightMargin: Theme.sizes.pageMargin
        y: Theme.sizes.headerTop
        score: 92
        onSecurityRequested: root.currentPage = "security"
    }

    // Placeholder content until the pages are built (step UI-3 and later).
    Column {
        anchors.left: parent.left
        anchors.leftMargin: Theme.sizes.pageMargin
        y: Theme.sizes.contentTop
        spacing: 8

        Text {
            text: root.pageTitles[root.currentPage]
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

    // Bottom left: two-line status.
    Column {
        anchors.left: parent.left
        anchors.leftMargin: Theme.sizes.pageMargin
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 16
        spacing: 2

        Text {
            text: qsTr("148 entries")
            textFormat: Text.PlainText
            color: Theme.colors.textMuted
            font.family: Theme.fonts.ui
            font.pixelSize: 13
            font.weight: Font.Medium
        }

        Text {
            text: qsTr("Last changed today, 14:02")
            textFormat: Text.PlainText
            color: Theme.colors.textMuted
            font.family: Theme.fonts.ui
            font.pixelSize: 12
        }
    }

    Dock {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        currentPage: root.currentPage
        onPageRequested: page => root.currentPage = page
        onLockRequested: root.lockRequested()
    }

    // Bottom right: keyboard shortcuts.
    Column {
        anchors.right: parent.right
        anchors.rightMargin: Theme.sizes.pageMargin
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 16
        spacing: 4

        KeyHint {
            anchors.right: parent.right
            keys: "Ctrl K"
            label: qsTr("Search")
        }

        KeyHint {
            anchors.right: parent.right
            keys: "Ctrl L"
            label: qsTr("Lock")
        }
    }
}