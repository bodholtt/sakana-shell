import Quickshell
import QtQuick
import qs.services
import qs.components
import qs.components.generic

Rectangle {
    implicitWidth: label.implicitWidth
    height: Theme.barHeight
    color: Theme.accent4bg

    Rectangle {
        height: 1
        color: Theme.accent4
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
        color: Theme.accent4
        text: " On"
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            Quickshell.execDetached([
                "sh", "-c",
                "pgrep -a ghostty | grep -q 'bluetooth-popup' && pkill -f 'bluetooth-popup' || ghostty --class=bluetooth-popup --title=bluetooth --gtk-single-instance=false -e bluetuith --no-warning"
            ]);
        }
    }
}
