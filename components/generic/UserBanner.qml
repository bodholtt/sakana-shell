import QtQuick
import qs.services

Rectangle {
    id: banner
    width: parent ? parent.width : 0
    height: 64
    color: Theme.activeBg

    Row {
        x: 12
        anchors.verticalCenter: parent.verticalCenter
        spacing: 12

        // Avatar frame
        Rectangle {
            width: 44
            height: 44
            radius: 4
            color: Theme.dark
            border.width: 1
            border.color: Theme.activeBorder

            Image {
                anchors.fill: parent
                anchors.margins: 1
                source: UserInfoService.avatarSource !== "" ? UserInfoService.avatarSource : ""
                visible: status === Image.Ready
                fillMode: Image.PreserveAspectCrop
                sourceSize: Qt.size(88, 88)
                asynchronous: true
            }

            // Fallback: first letter of the name
            Label {
                anchors.centerIn: parent
                visible: UserInfoService.avatarChecked && UserInfoService.avatarSource === ""
                text: UserInfoService.displayName.charAt(0).toUpperCase()
                font.pixelSize: 20
                font.weight: Font.Bold
                color: Theme.text
            }
        }

        Column {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 2

            Label {
                text: UserInfoService.displayName
                font.weight: Font.Bold
                color: Theme.text
            }
            Label {
                text: UserInfoService.username + "@" + UserInfoService.hostname
                font.pixelSize: 11
                color: Theme.text
                opacity: 0.7
            }
        }
    }

    // Separator under the banner
    Rectangle {
        anchors {
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }
        height: 1
        color: Theme.activeBorder
    }
}
