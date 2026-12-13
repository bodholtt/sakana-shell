import QtQuick
import qs.services
import qs.components.generic

Item {
    id: header
    property string text: ""

    width: parent ? parent.width : 0
    height: 20

    Label {
        anchors.left: parent.left
        anchors.leftMargin: 8
        anchors.verticalCenter: parent.verticalCenter
        text: header.text.toUpperCase()
        font.pixelSize: 10
        font.weight: Font.Bold
        color: Theme.text
        opacity: 0.5
    }
}