import Quickshell
import QtQuick
import qs.services
import qs.components
import qs.components.generic

Rectangle {
    implicitWidth: label.implicitWidth
    height: Theme.barHeight
    color: Theme.accent6bg

    Rectangle {
        height: 1
        color: Theme.accent6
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
        color: Theme.accent6
        text: "󰸉"
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            Quickshell.execDetached([
                "sh", "-c",
                "pgrep -a ghostty | grep -q 'wallpaper-popup' && pkill -f 'wallpaper-popup' || ghostty --class=wallpaper-popup --title=wallpaper --gtk-single-instance=false -e awtwall"
            ])
        }
    }
}