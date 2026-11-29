// SPDX-License-Identifier: AGPL-3.0-or-later

pragma ComponentBehavior: Bound

import QtQuick

// The start page: recently used entries on the left; generator and one-time codes on the right.
Item {
    id: root

    signal allEntriesRequested()

    // Left column: recently used entries, from the C++ model.
    Item {
        id: recentColumn

        x: Theme.sizes.pageMargin
        width: (root.width - 2 * Theme.sizes.pageMargin - 64) * 0.58
        height: root.height

        SectionLabel {
            id: recentLabel

            text: qsTr("Recently used")
        }

        TextButton {
            anchors.right: parent.right
            anchors.verticalCenter: recentLabel.verticalCenter
            text: qsTr("All %1").arg(recentList.count)
            textColor: Theme.colors.accent
            fontSize: 12
            onClicked: root.allEntriesRequested()
        }

        ListView {
            id: recentList

            anchors.top: recentLabel.bottom
            anchors.topMargin: 6
            anchors.bottom: parent.bottom
            width: parent.width
            clip: true
            boundsBehavior: Flickable.StopAtBounds

            model: EntryListModel {}

            delegate: EntryRow {
                width: ListView.view.width
                // Copying follows in step UI-5.
            }
        }
    }

    // Right column: generator and one-time codes. Still static; they come alive in UI-5 and UI-7.
    Column {
        x: recentColumn.x + recentColumn.width + 64
        width: root.width - x - Theme.sizes.pageMargin
        spacing: 36

        Column {
            width: parent.width
            spacing: 12

            SectionLabel {
                text: qsTr("Generator")
            }

            Text {
                width: parent.width
                text: "k7#Vq2!mZp-9Lr&xT4w"
                textFormat: Text.PlainText
                wrapMode: Text.WrapAnywhere
                color: Theme.colors.textData
                font.family: Theme.fonts.mono
                font.pixelSize: 18
            }

            Row {
                spacing: 12

                Row {
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 3

                    Repeater {
                        model: 4

                        delegate: Rectangle {
                            width: 17
                            height: 3
                            radius: 1.5
                            color: Theme.colors.accent
                        }
                    }
                }

                Text {
                    text: qsTr("Very strong · 20 characters")
                    textFormat: Text.PlainText
                    color: Theme.colors.textMuted
                    font.family: Theme.fonts.ui
                    font.pixelSize: 12
                }
            }

            Row {
                spacing: 20

                OutlineButton {
                    text: qsTr("Copy")
                    iconPath: Icons.copy
                }

                TextButton {
                    anchors.verticalCenter: parent.verticalCenter
                    text: qsTr("Roll again")
                }
            }
        }

        Column {
            width: parent.width

            SectionLabel {
                bottomPadding: 4
                text: qsTr("One-time codes")
            }

            Repeater {
                model: [
                    { label: "GitHub", code: "482 913" },
                    { label: "Mail", code: "719 204" },
                    { label: "Uni-Portal", code: "266 041" },
                    { label: "Cloud-Speicher", code: "903 557" }
                ]

                delegate: Item {
                    id: codeRow

                    required property var modelData

                    width: parent.width
                    height: 46

                    Text {
                        anchors.left: parent.left
                        anchors.right: codeText.left
                        anchors.rightMargin: 14
                        anchors.verticalCenter: parent.verticalCenter
                        text: codeRow.modelData.label
                        textFormat: Text.PlainText
                        elide: Text.ElideRight
                        color: Theme.colors.textSecondary
                        font.family: Theme.fonts.ui
                        font.pixelSize: 13
                    }

                    Text {
                        id: codeText

                        anchors.right: parent.right
                        anchors.verticalCenter: parent.verticalCenter
                        text: codeRow.modelData.code
                        textFormat: Text.PlainText
                        color: Theme.colors.textData
                        font.family: Theme.fonts.mono
                        font.pixelSize: 17
                        font.letterSpacing: 0.8
                    }

                    Rectangle {
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.bottom: parent.bottom
                        height: 1
                        color: Theme.colors.hairline
                    }
                }
            }
        }
    }
}