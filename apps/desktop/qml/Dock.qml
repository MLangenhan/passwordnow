// SPDX-License-Identifier: AGPL-3.0-or-later

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Shapes

// The dock tab ("Lasche") that grows out of the bottom edge of the window.
Item {
    id: root

    // Key of the page that is shown right now, e.g. "start".
    property string currentPage: "start"
    // The lock button, so others can find out where it is (for the lock animation).
    property alias lockButton: lockDockButton

    signal pageRequested(string page)
    signal lockRequested()

    implicitWidth: 576
    implicitHeight: 64

    // The tab shape: 45° sides, very round top corners, soft fillets into the edge.
    Shape {
        anchors.fill: parent
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            fillColor: Theme.colors.dock
            strokeColor: Theme.colors.border
            strokeWidth: 1

            PathSvg {
                path: "M0 64 L4 64 Q24 64 38.1 49.9 L64 24 Q88 0 122 0 L454 0 "
                      + "Q488 0 512 24 L537.9 49.9 Q552 64 572 64 L576 64 Z"
            }
        }
    }

    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 12
        spacing: 2

        Repeater {
            model: [
                { key: "start", label: qsTr("Start"), icon: Icons.start },
                { key: "entries", label: qsTr("All entries"), icon: Icons.entries },
                { key: "favorites", label: qsTr("Favorites"), icon: Icons.favorites },
                { key: "generator", label: qsTr("Generator"), icon: Icons.generator },
                { key: "security", label: qsTr("Security"), icon: Icons.security }
            ]

            delegate: DockButton {
                required property var modelData

                text: modelData.label
                iconPath: modelData.icon
                active: root.currentPage === modelData.key
                onClicked: root.pageRequested(modelData.key)
            }
        }

        // Divider between pages and the two system actions.
        Item {
            width: 13
            height: 40

            Rectangle {
                anchors.centerIn: parent
                width: 1
                height: 22
                color: Theme.colors.border
            }
        }

        DockButton {
            text: qsTr("Settings")
            iconPath: Icons.settings
            active: root.currentPage === "settings"
            onClicked: root.pageRequested("settings")
        }

        DockButton {
            id: lockDockButton

            text: qsTr("Lock")
            iconPath: Icons.lock
            onClicked: root.lockRequested()
        }
    }
}