pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    property int percent: 0
    property bool available: false

    // Step by `step` percent via brightnessctl (same as `set 5%+` / `set 5%-`)
    function changeBy(step) {
        if (!available) return;
        setter.command = ["brightnessctl", "-c", "backlight", "set",
                          Math.abs(step) + "%" + (step > 0 ? "+" : "-")];
        setter.running = true;
    }

    function refresh() { query.running = true; }

    // Apply a change, then re-read the new value
    Process {
        id: setter
        onExited: root.refresh()
    }

    // Machine-readable output: device,class,current,percent%,max
    Process {
        id: query
        running: true
        command: ["brightnessctl", "-c", "backlight", "-m"]
        stdout: StdioCollector {
            onStreamFinished: {
                const parts = text.trim().split(",");
                if (parts.length < 5) { root.available = false; return; }
                root.percent = parseInt(parts[3]);
                root.available = true;
            }
        }
    }

    // Catches changes made elsewhere (keybinds, other tools)
    Timer {
        interval: 2000
        running: root.available
        repeat: true
        onTriggered: root.refresh()
    }
}