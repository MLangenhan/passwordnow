// SPDX-License-Identifier: AGPL-3.0-or-later

pragma Singleton

import QtQuick

// Design tokens from docs/design/DESIGN.md.
// Every colour, font, size and duration in the UI comes from here, so a design
// change is made in exactly one place.
QtObject {
    // Inline component types give each group a real type, so the QML compiler
    // and the linter know exactly which properties exist.
    component Colors: QtObject {
        readonly property color background: "#0E0F0C"
        readonly property color backgroundText: "#171914"
        readonly property color surface: "#151712"
        readonly property color dock: "#171914"
        readonly property color hairline: "#1C1F18"
        readonly property color border: "#2A2E25"
        readonly property color borderStrong: "#3A3F33"

        readonly property color textPrimary: "#EDEFE6"
        readonly property color textData: "#D6DACD"
        readonly property color textSecondary: "#B4BAAB"
        readonly property color textMuted: "#8E9486"

        readonly property color accent: "#C6F432"
        readonly property color accentHover: "#DDFF6E"
        readonly property color accentPressed: "#A9D41F"
        readonly property color textOnAccent: "#0E0F0C"

        readonly property color caution: "#F2C94C"
        readonly property color warning: "#FF8A5B"
        readonly property color warningText: "#FFB08A"
    }

    component Fonts: QtObject {
        readonly property string ui: "Geist"
        readonly property string mono: "Geist Mono"
    }

    component Sizes: QtObject {
        readonly property int pageMargin: 56
        readonly property int headerTop: 32
        readonly property int headerHeight: 44
        readonly property int contentTop: 104
        readonly property int bottomZone: 96
    }

    component Motion: QtObject {
        // Tabs, filters, hover: quick cross-fades.
        readonly property int quick: 140
        // Small elements fading or moving in.
        readonly property int normal: 200
        // Sliding between main pages.
        readonly property int page: 260
        // Manual lock: the app shrinks into the lock button.
        readonly property int lock: 460
        // cubic-bezier(0.2, 0.7, 0.2, 1) in the format of Easing.BezierSpline.
        readonly property var easeOut: [0.2, 0.7, 0.2, 1, 1, 1]
        // cubic-bezier(0.7, 0, 0.2, 1): slow start, fast middle, soft end. Used for locking.
        readonly property var easeInOut: [0.7, 0, 0.2, 1, 1, 1]
    }

    readonly property Colors colors: Colors {}
    readonly property Fonts fonts: Fonts {}
    readonly property Sizes sizes: Sizes {}
    readonly property Motion motion: Motion {}
    // Colour of the security score: lime from 80, yellow from 60, orange below.
    function scoreColor(score: int): color {
        if (score >= 80)
            return colors.accent
        if (score >= 60)
            return colors.caution
        return colors.warning
    }
}