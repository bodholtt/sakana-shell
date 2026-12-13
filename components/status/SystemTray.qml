import Quickshell
import Quickshell.Services.SystemTray
import QtQuick
import qs.services

Rectangle {
    visible: SystemTray.items.values.length > 0   // hide the box when the tray is empty
    implicitWidth: row.implicitWidth + 16
    implicitHeight: Theme.barHeight
    color: "transparent"

    // top accent line, same as the other widgets (swap for your accent color)
    Rectangle {
        height: 1
        color: Theme.light
        anchors { top: parent.top; left: parent.left; right: parent.right }
    }

    Row {
        id: row
        anchors.centerIn: parent
        spacing: 8

        Repeater {
            model: SystemTray.items

            Item {
                id: trayItem
                required property var modelData   // a SystemTrayItem
                width: 16
                height: 16

                Image {
                    anchors.fill: parent
                    source: trayItem.modelData.icon
                    sourceSize: Qt.size(16, 16)
                    smooth: true
                }

                QsMenuAnchor {
                    id: menu
                    menu: trayItem.modelData.menu
                    anchor.window: QsWindow.window
                    anchor.edges: Edges.Top       // bar is at the bottom, so open upward
                    anchor.gravity: Edges.Top
                }

                function openMenu() {
                    const p = trayItem.mapToItem(null, 0, 0);
                    menu.anchor.rect = Qt.rect(p.x, p.y, width, height);
                    menu.open();
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton

                    onClicked: mouse => {
                        const item = trayItem.modelData;
                        if (mouse.button === Qt.LeftButton) {
                            if (item.onlyMenu && item.hasMenu) trayItem.openMenu();
                            else item.activate();
                        } else if (mouse.button === Qt.RightButton) {
                            if (item.hasMenu) trayItem.openMenu();
                        } else if (mouse.button === Qt.MiddleButton) {
                            item.secondaryActivate();
                        }
                    }

                    onWheel: wheel => trayItem.modelData.scroll(wheel.angleDelta.y, false)
                }
            }
        }
    }
}