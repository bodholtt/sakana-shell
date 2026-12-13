pragma Singleton
import Quickshell
import Quickshell.Services.Notifications
import QtQuick

Singleton {
    id: root

    readonly property var list: daemon.trackedNotifications
    readonly property int count: daemon.trackedNotifications.values.length
    readonly property var newestFirst: daemon.trackedNotifications.values.slice().reverse()

    property bool dnd: false
    property var popups: []
    property var expiry: ({})
    readonly property int defaultTimeout: 5000

    function clearAll() {
        const all = daemon.trackedNotifications.values.slice();
        for (const n of all)
            n.dismiss();
    }

    function showPopup(n) {
        // critical notifications stay until dismissed; others use their timeout or the default
        let ms = defaultTimeout;
        if (n.expireTimeout > 0)
            ms = n.expireTimeout * 1000;   // reported in seconds
        const e = root.expiry;
        e[n.id] = n.urgency === NotificationUrgency.Critical ? 0 : Date.now() + ms;
        root.expiry = e;
        root.popups = root.popups.concat([n]);
    }

    function hidePopup(n) {
        root.popups = root.popups.filter(p => p !== n);
        delete root.expiry[n.id];
    }

    // Removes expired toasts
    Timer {
        interval: 250
        repeat: true
        running: root.popups.length > 0
        onTriggered: {
            const now = Date.now();
            root.popups = root.popups.filter(n => {
                const t = root.expiry[n.id];
                return t === 0 || t > now;
            });
        }
    }

    NotificationServer {
        id: daemon
        keepOnReload: true
        actionsSupported: true
        bodyMarkupSupported: true
        imageSupported: true

        // Notifications are discarded unless tracked, so track them all
        onNotification: n => {
            n.tracked = true;
            n.closed.connect(() => root.hidePopup(n));   // sender withdrew it
            if (!root.dnd)
                root.showPopup(n);
        }
    }
}
