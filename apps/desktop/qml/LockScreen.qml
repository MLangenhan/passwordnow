// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick
import QtQuick.Controls

// The screen shown while the vault is locked.
Item {
    id: root

    // Emitted when the user submits a non-empty master password.
    signal unlockRequested(string password)

    // Puts the keyboard focus into the password field.
    function focusPassword() {
        passwordField.forceActiveFocus()
    }

    // Checks the input and either shakes the field or emits unlockRequested.
    function submit() {
        if (passwordField.text.length === 0) {
            shake.restart()
            return
        }
        const password = passwordField.text
        passwordField.clear()
        root.unlockRequested(password)
    }

    // Giant, almost invisible clock in the background.
    Text {
        id: clock

        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.rightMargin: -24
        anchors.bottomMargin: -86
        text: Qt.formatTime(new Date(), "hh:mm")
        textFormat: Text.PlainText
        color: Theme.colors.backgroundText
        font.family: Theme.fonts.ui
        font.pixelSize: 360
        font.weight: Font.Light
        font.letterSpacing: -20
        Accessible.ignored: true

        Timer {
            interval: 1000
            running: root.visible
            repeat: true
            onTriggered: clock.text = Qt.formatTime(new Date(), "hh:mm")
        }
    }

    Column {
        anchors.centerIn: parent
        width: 340
        spacing: 18

        Row {
            Text {
                text: "PasswordNow"
                textFormat: Text.PlainText
                color: Theme.colors.textPrimary
                font.family: Theme.fonts.ui
                font.pixelSize: 16
                font.weight: Font.Bold
            }
            Text {
                text: "_"
                textFormat: Text.PlainText
                color: Theme.colors.accent
                font.family: Theme.fonts.ui
                font.pixelSize: 16
                font.weight: Font.Bold
            }
        }

        Text {
            text: qsTr("Vault locked")
            textFormat: Text.PlainText
            color: Theme.colors.textPrimary
            font.family: Theme.fonts.ui
            font.pixelSize: 26
            font.weight: Font.Medium
        }

        TextField {
            id: passwordField

            width: parent.width
            height: 52
            leftPadding: 0
            rightPadding: 0
            echoMode: TextInput.Password
            passwordCharacter: "•"
            placeholderText: qsTr("Master password")
            placeholderTextColor: Theme.colors.textMuted
            color: Theme.colors.textPrimary
            selectionColor: Theme.colors.accent
            selectedTextColor: Theme.colors.textOnAccent
            font.family: Theme.fonts.ui
            font.pixelSize: 17
            // Tell the operating system not to learn, predict or show this input.
            inputMethodHints: Qt.ImhSensitiveData | Qt.ImhHiddenText
                              | Qt.ImhNoPredictiveText | Qt.ImhNoAutoUppercase
            focus: true
            onAccepted: root.submit()

            // Only an underline, no box. Turns lime while the field has focus.
            background: Rectangle {
                y: passwordField.height - height
                width: passwordField.width
                height: 1
                color: passwordField.activeFocus ? Theme.colors.accent : Theme.colors.borderStrong

                Behavior on color {
                    ColorAnimation { duration: Theme.motion.normal }
                }
            }

            transform: Translate { id: shakeOffset }
        }

        Button {
            id: unlockButton

            text: qsTr("Unlock")
            leftPadding: 22
            rightPadding: 22
            onClicked: root.submit()

            contentItem: Text {
                text: unlockButton.text
                textFormat: Text.PlainText
                color: Theme.colors.textOnAccent
                font.family: Theme.fonts.ui
                font.pixelSize: 14
                font.weight: Font.DemiBold
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }

            background: Rectangle {
                implicitHeight: 42
                radius: height / 2
                color: unlockButton.down ? Theme.colors.accentPressed
                     : unlockButton.hovered ? Theme.colors.accentHover
                     : Theme.colors.accent

                Behavior on color {
                    ColorAnimation { duration: Theme.motion.quick }
                }
            }
        }
    }

    // Short horizontal shake when the field is empty.
    SequentialAnimation {
        id: shake

        NumberAnimation { target: shakeOffset; property: "x"; to: -8; duration: 60 }
        NumberAnimation { target: shakeOffset; property: "x"; to: 7; duration: 70 }
        NumberAnimation { target: shakeOffset; property: "x"; to: -5; duration: 70 }
        NumberAnimation { target: shakeOffset; property: "x"; to: 3; duration: 70 }
        NumberAnimation { target: shakeOffset; property: "x"; to: 0; duration: 60 }
    }
}