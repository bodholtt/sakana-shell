import Quickshell
import Quickshell.Wayland
import QtQuick
import qs.services
import qs.components.menus.taskbarmenu

Row {
    id: root
    required property string output

    TaskbarMenu { id: menu }

    Repeater {
        model: NiriService.windowsFor(output, false)

        Rectangle {
            id: tile
            required property var modelData
            width: Theme.barHeight; height: Theme.barHeight
            color: modelData.is_focused ? Theme.activeBg : "transparent"

            Rectangle {
                height: 2
                color: modelData.is_focused ? Theme.activeBorder : "transparent"
                anchors {
                    bottom: parent.bottom
                    left: parent.left
                    right: parent.right
                }
            }
            Image {
                anchors.centerIn: parent
                width: 26; height: 26
                source: IconService.forApp(modelData.app_id)
                sourceSize: Qt.size(26, 26)
            }
            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                onPressed: mouse => {
                    if (mouse.button === Qt.RightButton)
                        menu.openFor(tile, tile.modelData.id);
                    else
                        NiriService.focusWindow(tile.modelData.id);
                }
            }
        }
    }
}