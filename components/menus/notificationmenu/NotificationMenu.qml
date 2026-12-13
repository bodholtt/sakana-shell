import Quickshell
import QtQuick
import qs.services
import qs.components
import qs.components.generic

ExpandingMenu {
    id: menu
    implicitWidth: 360

    anchor.edges: Edges.Top | Edges.Right
    anchor.gravity: Edges.Top | Edges.Left

    Column {
        width: parent.width
        spacing: 8

        Item {
            width: parent.width
            height: 24

            Label {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                text: "Notifications"
                font.weight: Font.Bold
            }
            Label {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                visible: NotificationService.count > 0
                text: "Clear all"
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onPressed: NotificationService.clearAll()
                }
            }
        }

        Label {
            visible: NotificationService.count === 0
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            text: "No notifications"
            opacity: 0.6
        }

        ListView {
            visible: NotificationService.count > 0
            width: parent.width
            height: Math.min(contentHeight, 420)
            clip: true
            spacing: 6
            model: NotificationService.newestFirst

            delegate: NotificationCard {
                required property var modelData
                notification: modelData
                width: ListView.view.width
            }
        }
    }
}
