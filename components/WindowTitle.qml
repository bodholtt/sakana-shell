import QtQuick
import qs.services
import qs.components.generic

Row {
    id: root
    visible: NiriService.focusedWindow !== null
    spacing: 8

    readonly property int maxLength: 50
    readonly property string title: NiriService.focusedWindow ? (NiriService.focusedWindow.title || "") : ""

    Image {
        width: 24; height: 24
        anchors.verticalCenter: parent.verticalCenter
        source: NiriService.focusedWindow ? IconService.forApp(NiriService.focusedWindow.app_id) : ""
        sourceSize: Qt.size(24, 24)
    }

    Label {
        anchors.verticalCenter: parent.verticalCenter
        text: root.title.length > root.maxLength
            ? root.title.slice(0, root.maxLength - 1) + "…"
            : root.title
    }
}