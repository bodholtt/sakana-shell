import QtQuick
import qs.services
import qs.components.menus.startmenu
import qs.components.generic

Rectangle {
    id: box
    implicitWidth: row.implicitWidth + 16
    implicitHeight: Theme.barHeight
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

    Row {
        id: row
        anchors.centerIn: parent
        spacing: 6

        Label {
            anchors.verticalCenter: parent.verticalCenter
            color: Theme.accent4
            text: ""
        }

        Label {
            anchors.verticalCenter: parent.verticalCenter
            visible: text !== ""
            color: Theme.accent4
            text: UserInfoService.hostname
        }
    }

    StartMenu {
        id: menu
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onPressed: menu.toggleAt(box)
    }
}