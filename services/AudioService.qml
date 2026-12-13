pragma Singleton
import Quickshell
import Quickshell.Services.Pipewire
import QtQuick

Singleton {
    id: root

    readonly property var sink: Pipewire.defaultAudioSink
    readonly property bool ready: sink !== null && sink.audio !== null

    readonly property real volume: ready ? sink.audio.volume : 0   // 0.0 - 1.0
    readonly property bool muted: ready ? sink.audio.muted : false
    readonly property int percent: Math.round(volume * 100)

    // Binds the node so its volume/mute properties actually update
    PwObjectTracker {
        objects: root.sink ? [root.sink] : []
    }

    // Change by `step` percent, snapped to the step grid and clamped to 0-100
    function changeBy(step) {
        if (!ready)
            return;
        const stepped = Math.round((percent + step) / 5) * 5;
        sink.audio.volume = Math.max(0, Math.min(100, stepped)) / 100;
    }

    function toggleMute() {
        if (!ready)
            return;
        sink.audio.muted = !sink.audio.muted;
    }
}
