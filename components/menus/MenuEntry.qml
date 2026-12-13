import QtQuick
import qs.services
import qs.components.generic

Rectangle {
    id: entry
    property string icon: ""
    property string text: ""
    property int indent: 0
    property int iconWidth: 20
    property int iconSpacing: 6
    signal triggered

    width: parent ? parent.width : 0
    height: 24
    color: area.containsMouse ? Theme.activeBg : "transparent"

    Row {
        anchors.left: parent.left
        anchors.leftMargin: 8 + entry.indent
        anchors.verticalCenter: parent.verticalCenter
        spacing: entry.iconSpacing

        Label {
            visible: entry.icon !== ""
            width: entry.iconWidth
            horizontalAlignment: Text.AlignHCenter
            text: entry.icon
        }

        Label {
            text: entry.text
        }
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onPressed: entry.triggered()
    }
}
