// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick
import QtQuick.Controls

ApplicationWindow {
    id: window

    width: 1100
    height: 700
    visible: true
    title: "PasswordNow"
    color: "#11111b"

    Column {
        id: welcome

        anchors.centerIn: parent
        spacing: 12

        // Start slightly transparent and small, then animate in.
        opacity: 0
        scale: 0.9
        Component.onCompleted: {
            opacity = 1
            scale = 1
        }
        Behavior on opacity { NumberAnimation { duration: 700; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: 700; easing.type: Easing.OutBack } }

        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 72
            height: 72
            radius: 20
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: "#89b4fa" }
                GradientStop { position: 1.0; color: "#cba6f7" }
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "PasswordNow"
            color: "#cdd6f4"
            font.pixelSize: 32
            font.weight: Font.DemiBold
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: qsTr("Your vault is being built.")
            color: "#7f849c"
            font.pixelSize: 16
        }
    }
}