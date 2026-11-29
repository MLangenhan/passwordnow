// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick
import QtQuick.Controls
import QtQuick.Effects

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

    // During (un)locking only a circle of the app is visible: its centre and radius.
    property point revealCenter: Qt.point(width / 2, height)
    property real revealRadius: 0
    readonly property real fullRadius: Math.hypot(width, height)
    readonly property bool revealing: lockAnimation.running || unlockAnimation.running

    // Manual lock: the app shrinks in a circle into the lock button.
    function lockWithAnimation() {
        if (locked || revealing)
            return
        revealCenter = shell.lockButtonCenter(window.contentItem)
        revealRadius = fullRadius
        lockAnimation.start()
    }

    // Automatic lock (timeout, screen lock): content disappears immediately.
    function lockImmediately() {
        lockAnimation.stop()
        unlockAnimation.stop()
        locked = true
        lockScreen.focusPassword()
    }

    // Unlock: the app grows in a circle out of the lock button.
    function unlock() {
        revealCenter = shell.lockButtonCenter(window.contentItem)
        revealRadius = 0
        // Start the animation first, so the app never shows unmasked for a frame.
        unlockAnimation.start()
        locked = false
    }

    LockScreen {
        id: lockScreen

        anchors.fill: parent
        visible: window.locked || window.revealing
        // Placeholder until the Rust core is connected: any non-empty password unlocks.
        onUnlockRequested: window.unlock()
    }

    AppShell {
        id: shell

        anchors.fill: parent
        visible: !window.locked
        onLockRequested: window.lockWithAnimation()

        // Only while (un)locking: draw the app through the circular mask below.
        layer.enabled: window.revealing
        layer.effect: MultiEffect {
            maskEnabled: true
            maskSource: revealMask
        }
    }

    // The mask: everything inside the circle is visible, everything outside is not.
    Item {
        id: revealMask

        anchors.fill: parent
        visible: false
        layer.enabled: true

        Rectangle {
            x: window.revealCenter.x - window.revealRadius
            y: window.revealCenter.y - window.revealRadius
            width: window.revealRadius * 2
            height: width
            radius: width / 2
            color: "black"
        }
    }

    NumberAnimation {
        id: lockAnimation

        target: window
        property: "revealRadius"
        to: 0
        duration: Theme.motion.lock
        easing.type: Easing.BezierSpline
        easing.bezierCurve: Theme.motion.easeInOut
        onFinished: {
            window.locked = true
            lockScreen.focusPassword()
        }
    }

    NumberAnimation {
        id: unlockAnimation

        target: window
        property: "revealRadius"
        to: window.fullRadius
        duration: Theme.motion.lock
        easing.type: Easing.BezierSpline
        easing.bezierCurve: Theme.motion.easeInOut
    }
}