// SPDX-License-Identifier: AGPL-3.0-or-later

pragma Singleton

import QtQuick

// SVG path data for all line icons, in a 24 × 24 coordinate system.
// Drawn by LineIcon with round caps and joins, like in the design mockups.
QtObject {
    readonly property string start: "M3 3h8v8H3zM13 3h8v5h-8zM13 10h8v11h-8zM3 13h8v8H3z"
    readonly property string entries: "M12 15a4 4 0 1 1-8 0a4 4 0 1 1 8 0zM10.8 12.2 20 3M17 6l3 3M14 9l2 2"
    readonly property string favorites: "m12 3 2.8 5.7 6.2.9-4.5 4.4 1 6.2-5.5-2.9-5.5 2.9 1-6.2L3 9.6l6.2-.9z"
    readonly property string generator: "M5 3h14a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2zM8.5 8.5h.01M15.5 8.5h.01M12 12h.01M8.5 15.5h.01M15.5 15.5h.01"
    readonly property string security: "M12 3 4 7v5c0 4.5 3.4 8.3 8 9 4.6-.7 8-4.5 8-9V7zm-3 9 2 2 4-4"
    readonly property string settings: "M4 7h10M18 7h2M4 17h4M12 17h8M18 7a2 2 0 1 1-4 0a2 2 0 1 1 4 0zM12 17a2 2 0 1 1-4 0a2 2 0 1 1 4 0z"
    readonly property string lock: "M6 11h12a2 2 0 0 1 2 2v6a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2v-6a2 2 0 0 1 2-2zM8 11V7a4 4 0 0 1 8 0v4"
    readonly property string search: "M18 11a7 7 0 1 1-14 0a7 7 0 1 1 14 0zM20 20l-3.5-3.5"
    readonly property string plus: "M12 5v14M5 12h14"
    readonly property string copy: "M11 9h8a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2h-8a2 2 0 0 1-2-2v-8a2 2 0 0 1 2-2zM5 15V5a2 2 0 0 1 2-2h10"
}