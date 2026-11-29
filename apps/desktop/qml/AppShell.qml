// SPDX-License-Identifier: AGPL-3.0-or-later
pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls

// The frame around every page while the vault is unlocked:
// header at the top, pages in the middle, status, dock and shortcuts at the bottom.
Item {
    id: root

    // Key of the page that is shown right now.
    property string currentPage: "start"

    // Direction of the last page change: 1 = the new page comes in from the right,
    // -1 = from the left. Follows the order of the pages in the dock.
    property int slideDirection: 1

    signal lockRequested()

    // Same order as in the dock. Settings sits right of the divider, so it comes last.
    readonly property var pageOrder: ["start", "entries", "favorites", "generator", "security", "settings"]

    readonly property var pageTitles: ({
        start: qsTr("Start"),
        entries: qsTr("All entries"),
        favorites: qsTr("Favorites"),
        generator: qsTr("Generator"),
        security: qsTr("Security"),
        settings: qsTr("Settings")
    })

    // Switches to another main page with a slide in dock direction.
    function showPage(page: string) {
        if (page === currentPage)
            return
        slideDirection = pageOrder.indexOf(page) > pageOrder.indexOf(currentPage) ? 1 : -1
        currentPage = page
        if (page === "start")
            pageStack.replaceCurrentItem(startPage)
        else
            pageStack.replaceCurrentItem(placeholderPage, { title: pageTitles[page] })
    }

    // Centre of the lock button in the coordinates of `target` (for the lock animation).
    function lockButtonCenter(target: Item): point {
        const button = dock.lockButton
        return button.mapToItem(target, button.width / 2, button.height / 2)
    }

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
        onSecurityRequested: root.showPage("security")
    }

    Component {
        id: startPage

        StartPage {
            onAllEntriesRequested: root.showPage("entries")
        }
    }

    Component {
        id: placeholderPage

        PagePlaceholder {}
    }

    // The pages. Only this area slides; header and bottom zone stay where they are.
    StackView {
        id: pageStack

        anchors.fill: parent
        anchors.topMargin: Theme.sizes.contentTop
        anchors.bottomMargin: Theme.sizes.bottomZone
        clip: true

        Component.onCompleted: push(startPage, {}, StackView.Immediate)

        // New page: slides in from the side it sits on in the dock.
        replaceEnter: Transition {
            XAnimator {
                from: root.slideDirection * pageStack.width
                to: 0
                duration: Theme.motion.page
                easing.type: Easing.BezierSpline
                easing.bezierCurve: Theme.motion.easeOut
            }
        }

        // Old page: slides out to the opposite side.
        replaceExit: Transition {
            XAnimator {
                from: 0
                to: -root.slideDirection * pageStack.width
                duration: Theme.motion.page
                easing.type: Easing.BezierSpline
                easing.bezierCurve: Theme.motion.easeOut
            }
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
        id: dock

        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        currentPage: root.currentPage
        onPageRequested: page => root.showPage(page)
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