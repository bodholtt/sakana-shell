import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import qs.services
import qs.components.status

PanelWindow {
    required property var modelData
    screen: modelData

    WlrLayershell.namespace: "sakana-bar"

    anchors { bottom: true; left: true; right: true }
    implicitHeight: Theme.barHeight
    color: Theme.taskbarColor

    RowLayout {
        spacing: 0
        anchors.fill: parent
        StartMenuButton {}
        Taskbar { output: modelData.name; Layout.fillWidth: true }
        Workspaces { output: modelData.name }
        StatusArea {}
    }

    WindowTitle {
        anchors.centerIn: parent
    }
}