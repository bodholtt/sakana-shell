import Quickshell
import QtQuick
import Quickshell.Io
import qs.services
import qs.components
import qs.components.generic

Rectangle {
    implicitWidth: label.implicitWidth
    height: Theme.barHeight
    color: Theme.accent5bg

    Rectangle {
        height: 1
        color: Theme.accent5
        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
        }
    }

    Label {
        id: label
        padding: 4
        anchors.centerIn: parent
        color: Theme.accent5
        text: NetworkService.label
        SystemClock { id: clock; precision: SystemClock.Minutes }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: console.log("network menu goes here")
    }
}