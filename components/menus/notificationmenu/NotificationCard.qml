import QtQuick
import Quickshell.Services.Notifications
import qs.services
import qs.components
import qs.components.generic

Rectangle {
    id: card
    required property var notification

    function isFile(p) {
        return p && (p.startsWith("file://") || p.startsWith("/"));
    }

    function toUrl(p) {
        return p.startsWith("/") ? "file://" + p : p;
    }

    function imageSource() {
        const n = card.notification;
        if (n.image && n.image !== "")
            return toUrl(n.image);
        if (isFile(n.appIcon))
            return toUrl(n.appIcon);
        return IconService.forApp(n.appIcon || n.appName);
    }

    readonly property int imageDimension: 64

    height: content.implicitHeight + 16
    radius: Theme.radius
    color: Theme.dark
    
    property int borderWidth: 0
    property color borderColor: Theme.light

    readonly property bool critical: notification.urgency === NotificationUrgency.Critical
    border.width: critical ? Math.max(1, borderWidth) : borderWidth
    border.color: critical ? Theme.accent : borderColor

    Row {
        id: content
        x: 8
        y: 8
        width: parent.width - 16
        spacing: 8

        Image {
            width: imageDimension
            height: imageDimension
            fillMode: Image.PreserveAspectCrop
            asynchronous: true
            sourceSize: Qt.size(imageDimension * 2, imageDimension * 2)
            source: card.imageSource()
        }

        Column {
            width: parent.width - imageDimension - 20 - 16
            spacing: 2
            Label {
                width: parent.width
                text: card.notification.summary
                font.weight: Font.Bold
                wrapMode: Text.Wrap
            }
            Label {
                visible: text !== ""
                width: parent.width
                text: card.notification.body
                textFormat: Text.StyledText
                wrapMode: Text.Wrap
            }
            Label {
                width: parent.width
                text: card.notification.appName
                font.pixelSize: Theme.fontSizeSmall
                opacity: 0.7
                elide: Text.ElideRight
            }

            Row {
                visible: card.notification.actions.length > 0
                spacing: 6
                Repeater {
                    model: card.notification.actions
                    Rectangle {
                        required property var modelData
                        width: actionLabel.implicitWidth + 16
                        height: 24
                        radius: Theme.radius
                        color: actionArea.containsMouse ? Theme.activeBg : Theme.dark

                        Label {
                            id: actionLabel
                            anchors.centerIn: parent
                            text: parent.modelData.text
                            font.pixelSize: Theme.fontSizeSmall
                        }
                        MouseArea {
                            id: actionArea
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onPressed: parent.modelData.invoke()
                        }
                    }
                }
            }
        }

        Label {
            width: 20
            text: "✕"
            horizontalAlignment: Text.AlignRight
            opacity: closeArea.containsMouse ? 1 : 0.6

            MouseArea {
                id: closeArea
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onPressed: card.notification.dismiss()
            }
        }
    }
}
