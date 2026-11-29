// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick
import QtQuick.Controls

ApplicationWindow {
    id: window

    width: 1280
    height: 800
    minimumWidth: 960
    minimumHeight: 640
    visible: true
    title: "PasswordNow"
    color: Theme.colors.background

    // The app always starts locked.
    property bool locked: true

    LockScreen {
        id: lockScreen

        anchors.fill: parent
        visible: window.locked
        // Placeholder until step 3: any non-empty password unlocks.
        onUnlockRequested: window.locked = false
    }

    Text {
        anchors.centerIn: parent
        visible: !window.locked
        text: qsTr("Unlocked. The vault follows in the next step.")
        textFormat: Text.PlainText
        color: Theme.colors.textMuted
        font.family: Theme.fonts.ui
        font.pixelSize: 15
    }
}