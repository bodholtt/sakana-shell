import Quickshell
import QtQuick
import qs.services
import qs.components.generic
import qs.components.menus

ExpandingMenu {
    id: menu

    property int windowId: -1
    padding: 0

    // Anchor to a tile and show
    function openFor(tile, id) {
        windowId = id;
        openAt(tile);
    }

    Column {
        width: parent.width

        MenuEntry {
            text: "Screenshot"
            onTriggered: {
                NiriService.screenshotWindow(menu.windowId);
                menu.visible = false;
            }
        }
        MenuEntry {
            text: "Close"
            onTriggered: {
                NiriService.closeWindow(menu.windowId);
                menu.visible = false;
            }
        }
    }
}
