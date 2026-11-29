// SPDX-License-Identifier: AGPL-3.0-or-later

import QtQuick
import QtQuick.Controls

// A button that is only an icon. `text` is used for the tooltip and screen readers.
AbstractButton {
    id: control

    property string iconPath
    property color iconColor: Theme.colors.textSecondary
    property real iconSize: 17

    implicitWidth: 40
    implicitHeight: 40
    hoverEnabled: true
    Accessible.name: text

    ToolTip.visible: hovered
    ToolTip.text: text
    ToolTip.delay: 600

    contentItem: Item {
        LineIcon {
            anchors.centerIn: parent
            path: control.iconPath
            size: control.iconSize
            color: control.hovered ? Theme.colors.textPrimary : control.iconColor

            Behavior on color {
                ColorAnimation { duration: Theme.motion.quick }
            }
        }
    }

    background: Item {}
}