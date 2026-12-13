import QtQuick
import qs.services
import qs.components
import qs.components.menus.notificationmenu
import qs.components.generic

Rectangle {
    id: box
    implicitWidth: label.implicitWidth + 16
    implicitHeight: Theme.barHeight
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
        anchors.centerIn: parent
        color: Theme.accent5
        text: (NotificationService.count > 0 ? "󱅫" : "󰂚")
    }

    NotificationMenu {
        id: menu
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onPressed: {
            menu.toggleAt(box);
        }
    }
}
