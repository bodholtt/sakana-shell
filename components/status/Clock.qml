import Quickshell
import QtQuick
import qs.services
import qs.components
import qs.components.generic

Rectangle {
    implicitWidth: label.implicitWidth
    height: Theme.barHeight
    color: Theme.accent2bg

    Rectangle {
        height: 1
        color: Theme.accent2
        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
        }
    }

    Label {
        id: label
        padding: 8
        anchors.centerIn: parent
        color: Theme.accent2
        text: Qt.formatDateTime(clock.date, "󰥔 HH:mm 󰃮 MM/dd")
        SystemClock { id: clock; precision: SystemClock.Minutes }
    }
}