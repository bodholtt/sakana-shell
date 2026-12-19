import Quickshell
import QtQuick
import qs.services
import qs.components
import qs.components.generic

Rectangle {
    id: box
    implicitWidth: label.implicitWidth
    height: Theme.barHeight
    color: Theme.accent1bg

    readonly property var icons: [ " ", " ", "", " " ]
    readonly property string mutedIcon: ""

    function iconFor(pct) {
        const i = Math.min(icons.length - 1, Math.floor(pct / 100 * icons.length));
        return icons[i];
    }

    Rectangle {
        height: 1
        color: Theme.accent1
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
        color: Theme.accent1
        text: AudioService.muted
            ? box.mutedIcon
            : box.iconFor(AudioService.percent) + " " + AudioService.percent + "%"
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor

        // Accumulate wheel delta so touchpads (many tiny events) and mice
        // (one 120 notch per click) both step 5% at a time
        property real acc: 0
        onWheel: wheel => {
            acc += wheel.angleDelta.y;
            while (acc >= 120)  { AudioService.changeBy(5);  acc -= 120; }
            while (acc <= -120) { AudioService.changeBy(-5); acc += 120; }
        }

        onClicked: {
            Quickshell.execDetached([
                "sh", "-c",
                "pgrep -a ghostty | grep -q 'volume-mixer-popup' && pkill -f 'volume-mixer-popup' || ghostty --class=volume-mixer-popup --title='volume mixer' --gtk-single-instance=false -e wiremix --mouse"
            ])
        }
    }
}