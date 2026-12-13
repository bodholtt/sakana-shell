import QtQuick
import qs.services
import qs.components.generic

Rectangle {
    id: root
    required property string output

    readonly property int cell: 12      // width of each arrow/dot cell
    readonly property int pad: 2        // space around the row

    readonly property var spaces: NiriService.workspacesFor(output)
    readonly property var active: spaces.find(w => w.is_active) ?? null
    readonly property bool hasHigher: active !== null && spaces.some(w => w.idx > active.idx)
    readonly property bool hasLower: active !== null && spaces.some(w => w.idx < active.idx)

    function go(toHigher) {
        if (!active) return;
        if (toHigher ? !hasHigher : !hasLower) return;
        NiriService.focusWorkspaceOn(output, active.idx + (toHigher ? 1 : -1));
    }

    implicitWidth: row.implicitWidth + pad * 2
    implicitHeight: Theme.barHeight
    color: Theme.activeBg

    // focus indicator, as before
    Rectangle {
        height: 1
        color: root.active && root.active.is_focused ? Theme.activeBorder : "transparent"
        anchors { top: parent.top; left: parent.left; right: parent.right }
    }

    Row {
        id: row
        anchors.centerIn: parent
        height: parent.height

        // Left cell: lower workspace
        Item {
            width: root.cell
            height: parent.height

            Arrow {
                anchors.centerIn: parent
                direction: "left"
                color: Theme.text
                opacity: 0.8
                visible: root.hasLower
            }
            Rectangle {
                anchors.centerIn: parent
                width: 4; height: 4; radius: 2
                color: Theme.text
                opacity: 0.4
                visible: !root.hasLower
            }
        }

        Label {
            anchors.verticalCenter: parent.verticalCenter
            text: root.active ? String(root.active.name ?? root.active.idx) : ""
            color: Theme.text
        }

        // Right cell: higher workspace
        Item {
            width: root.cell
            height: parent.height

            Arrow {
                anchors.centerIn: parent
                direction: "right"
                color: Theme.text
                opacity: 0.8
                visible: root.hasHigher
            }
            Rectangle {
                anchors.centerIn: parent
                width: 4; height: 4; radius: 2
                color: Theme.text
                opacity: 0.4
                visible: !root.hasHigher
            }
        }
    }

    // One MouseArea on top: wheel anywhere, click on the left/right cells
    MouseArea {
        anchors.fill: parent
        hoverEnabled: true

        readonly property bool overLeft:  mouseX < root.pad + root.cell
        readonly property bool overRight: mouseX > width - root.pad - root.cell
        cursorShape: (overLeft && root.hasLower) || (overRight && root.hasHigher)
            ? Qt.PointingHandCursor : Qt.ArrowCursor

        onPressed: mouse => {
            if (overLeft)       root.go(false);
            else if (overRight) root.go(true);
        }

        // Accumulate so touchpads and mice both move one workspace per notch.
        // Scroll up = higher workspace, scroll down = lower.
        property real acc: 0
        onWheel: wheel => {
            acc += wheel.angleDelta.y;
            while (acc >= 120)  { root.go(true);  acc -= 120; }
            while (acc <= -120) { root.go(false); acc += 120; }
        }
    }
}