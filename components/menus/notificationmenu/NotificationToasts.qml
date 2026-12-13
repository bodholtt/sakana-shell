import Quickshell
import Quickshell.Wayland
import QtQuick
import qs.services

PanelWindow {
    visible: NotificationService.popups.length > 0

    anchors {
        top: true
        right: true
    }
    margins {
        top: 8
        right: 8
    }
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "qs-toast"
    color: "transparent"

    implicitWidth: 360
    implicitHeight: stack.implicitHeight

    Column {
        id: stack
        width: parent.width
        spacing: 6

        Repeater {
            model: NotificationService.popups

            Item {
                id: toast
                required property var modelData
                width: stack.width
                height: card.height

                NumberAnimation on opacity {
                    from: 0
                    to: 1
                    duration: 150
                }

                // Clicking a toast hides it (it stays in history).
                // Declared before the card so the card's own buttons win.
                MouseArea {
                    anchors.fill: parent
                    onPressed: NotificationService.hidePopup(toast.modelData)
                }

                NotificationCard {
                    id: card
                    width: parent.width
                    notification: toast.modelData
                    borderWidth: 1
                }
            }
        }
    }
}
