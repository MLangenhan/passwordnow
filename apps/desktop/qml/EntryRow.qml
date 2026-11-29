// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick
import QtQuick.Controls

// One row in an entry list: title (with its website on hover), username, copy button.
// Used as the delegate of a ListView whose model is an EntryListModel.
Item {
    id: row

    // Filled in by the ListView from the model's roles (see EntryListModel::roleNames).
    required property string title
    required property string username
    required property string url

    signal copyUsernameRequested()
    signal copyPasswordRequested()

    implicitHeight: 56

    HoverHandler {
        id: titleHover

        // Only the title area shows the website, not the whole row.
        target: titleLine
    }

    Column {
        anchors.left: parent.left
        anchors.right: copyButton.left
        anchors.rightMargin: 12
        anchors.verticalCenter: parent.verticalCenter

        Item {
            id: titleLine

            width: parent.width
            height: titleText.implicitHeight

            Text {
                id: titleText

                // Leaves room for the website while it is shown.
                width: Math.min(implicitWidth,
                                titleLine.width - (titleHover.hovered ? urlText.width + 10 : 0))
                text: row.title
                textFormat: Text.PlainText
                elide: Text.ElideRight
                color: Theme.colors.textPrimary
                font.family: Theme.fonts.ui
                font.pixelSize: 15
                font.weight: Font.Medium
            }

            Text {
                id: urlText

                anchors.left: titleText.right
                anchors.leftMargin: 10
                anchors.baseline: titleText.baseline
                width: Math.min(implicitWidth, 240)
                text: row.url
                textFormat: Text.PlainText
                elide: Text.ElideRight
                color: Theme.colors.textMuted
                font.family: Theme.fonts.ui
                font.pixelSize: 12
                opacity: titleHover.hovered ? 1 : 0
                transform: Translate { x: titleHover.hovered ? 0 : -6 }

                Behavior on opacity {
                    NumberAnimation { duration: Theme.motion.quick }
                }
            }
        }

        // Clicking the username copies it.
        AbstractButton {
            id: usernameButton

            width: Math.min(implicitContentWidth, parent.width)
            height: 22
            hoverEnabled: true
            Accessible.name: qsTr("Copy username %1").arg(row.username)
            ToolTip.visible: hovered
            ToolTip.text: qsTr("Copy username")
            ToolTip.delay: 600
            onClicked: row.copyUsernameRequested()

            contentItem: Text {
                text: row.username
                textFormat: Text.PlainText
                elide: Text.ElideMiddle
                color: usernameButton.hovered ? Theme.colors.textSecondary : Theme.colors.textMuted
                font.family: Theme.fonts.ui
                font.pixelSize: 12
                verticalAlignment: Text.AlignVCenter
            }

            background: Item {}
        }
    }

    IconButton {
        id: copyButton

        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        text: qsTr("Copy password")
        iconPath: Icons.copy
        iconColor: Theme.colors.accent
        iconSize: 16
        onClicked: row.copyPasswordRequested()
    }

    // Hairline under each row.
    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 1
        color: Theme.colors.hairline
    }
}