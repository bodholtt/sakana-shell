import QtQuick
import qs.services
import qs.components
import qs.components.generic

Rectangle {
    id: box
    visible: BrightnessService.available
    implicitWidth: label.implicitWidth
    implicitHeight: Theme.barHeight
    color: "transparent"

    readonly property var icons: ["󰛩", "󱩎", "󱩏", "󱩐", "󱩑", "󱩒", "󱩓", "󱩔", "󱩕", "󱩖", "󰛨"]

    function iconFor(pct) {
        return icons[Math.round(pct / 100 * (icons.length - 1))];
    }

    Rectangle {
        height: 1
        color: Theme.light
        anchors { top: parent.top; left: parent.left; right: parent.right }
    }

    Label {
        id: label
        padding: 8
        anchors.centerIn: parent
        color: Theme.light
        text: BrightnessService.percent + "% " + box.iconFor(BrightnessService.percent)
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor

        property real acc: 0
        onWheel: wheel => {
            acc += wheel.angleDelta.y;
            while (acc >= 120)  { BrightnessService.changeBy(5);  acc -= 120; }
            while (acc <= -120) { BrightnessService.changeBy(-5); acc += 120; }
        }
    }
}