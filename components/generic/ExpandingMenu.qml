import Quickshell
import QtQuick
import qs.services

PopupWindow {
    id: menu

    // Anything declared inside a PopupMenu { } lands in the padded content area
    default property alias content: contentArea.data

    property int padding: 8
    property int duration: 180
    property real reveal: 0              // 0 = collapsed, 1 = open
    property double closedAt: 0          // lets a trigger ignore the press that dismissed us
    property int closeDuration: 120
    property bool closing: false

    // Grows away from the anchor: upward if the popup opens above it
    readonly property bool opensUp: (anchor.gravity & Edges.Top) !== 0

    function openAt(item) {
        visible = false;
        anchor.item = item;
        anchor.rect = Qt.rect(0, 0, item.width, item.height);
        visible = true;
    }

    function close() {
        if (!visible || closing)
            return;
        closing = true;
        openAnim.stop();
        closeAnim.restart();
    }

    function toggleAt(item) {
        if (visible) {
            close();
        } else {
            openAt(item);
        }
    }

    visible: false
    grabFocus: true                      // click outside dismisses it
    color: "transparent"
    implicitWidth: 140
    implicitHeight: contentArea.childrenRect.height + padding * 2

    // Defaults: bottom-left of the popup on the top-left of the anchor item
    anchor.edges: Edges.Top | Edges.Left
    anchor.gravity: Edges.Top | Edges.Right
    anchor.adjustment: PopupAdjustment.Slide

    onVisibleChanged: {
        if (visible) {
            ActiveMenuService.opened(menu);
            reveal = 0;
            openAnim.restart();
        } else {
            ActiveMenuService.closed(menu);
            openAnim.stop();
            closedAt = Date.now();
        }
    }

    Component.onDestruction: ActiveMenuService.closed(menu)

    NumberAnimation {
        id: openAnim
        target: menu
        property: "reveal"
        from: 0
        to: 1
        duration: menu.duration
        easing.type: Easing.OutCubic
    }
    NumberAnimation {
        id: closeAnim
        target: menu
        property: "reveal"
        to: 0
        duration: menu.closeDuration
        easing.type: Easing.InCubic
        onFinished: {
            menu.closing = false;
            menu.visible = false;
        }
    }

    // The box: background and outline grow together
    Rectangle {
        id: box
        anchors.bottom: menu.opensUp ? parent.bottom : undefined
        anchors.top: menu.opensUp ? undefined : parent.top
        width: parent.width
        height: Math.max(2, parent.height * menu.reveal)
        radius: Theme.radius
        color: Theme.dark
        border.width: 1
        border.color: Theme.light

        // Full-size clipped layer, pinned to the same edge so content isn't squashed
        Item {
            anchors.bottom: menu.opensUp ? parent.bottom : undefined
            anchors.top: menu.opensUp ? undefined : parent.top
            width: parent.width
            height: menu.height
            clip: true
            opacity: menu.reveal

            Item {
                id: contentArea
                x: menu.padding
                y: menu.padding
                width: parent.width - menu.padding * 2
                height: childrenRect.height
            }
        }
    }
}
