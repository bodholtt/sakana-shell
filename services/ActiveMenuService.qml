pragma Singleton
import Quickshell

Singleton {
    property var current: null

    // Called by a menu when it opens: closes whichever menu was open before
    function opened(menu) {
        if (current && current !== menu) current.visible = false;
        current = menu;
    }

    // Called by a menu when it closes
    function closed(menu) {
        if (current === menu) current = null;
    }

    function closeAll() {
        if (current) current.visible = false;
    }
}