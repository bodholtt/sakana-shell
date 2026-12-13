pragma Singleton
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property var workspaces: []
    property var windows: []
    readonly property var focusedWindow: windows.find(w => w.is_focused) || null
    readonly property string focusedOutput: {
        const ws = workspaces.find(w => w.is_focused);
        return ws ? ws.output : "";
    }

    function workspacesFor(output) {
        return workspaces.filter(w => w.output === output);
    }

    function posOf(w) {
        return (w.layout && w.layout.pos_in_scrolling_layout) || null;
    }

    function windowsFor(output, activeOnly) {
        const wsById = {};
        for (const ws of workspaces)
            wsById[ws.id] = ws;

        return windows.filter(w => {
            const ws = wsById[w.workspace_id];
            return ws && ws.output === output && (!activeOnly || ws.is_active);
        }).sort((a, b) => {
            const wa = wsById[a.workspace_id].idx;
            const wb = wsById[b.workspace_id].idx;
            if (wa !== wb)
                return wa - wb;

            const pa = posOf(a), pb = posOf(b);
            if (pa && pb)
                return pa[0] - pb[0] || pa[1] - pb[1];
            if (pa)
                return -1;     // tiled before floating
            if (pb)
                return 1;
            return a.id - b.id;    // floating: stable by id
        });
    }

    function runAction(args) {
        Quickshell.execDetached(["niri", "msg", "action"].concat(args));
    }

    function focusWorkspace(idx) {
        runAction(["focus-workspace", String(idx)]);
    }

    function focusWorkspaceOn(output, idx) {
        // Already on this monitor: just switch workspace, no monitor change
        if (output === focusedOutput) {
            focusWorkspace(idx);
            return;
        }
        Quickshell.execDetached(["sh", "-c", "niri msg action focus-monitor \"$1\" && niri msg action focus-workspace \"$2\"", "sh", output, String(idx)]);
    }

    function focusWindow(id) {
        runAction(["focus-window", "--id", String(id)]);
    }

    function closeWindow(id) {
        runAction(["close-window", "--id", String(id)]);
    }
    
    function screenshotWindow(id) {
        runAction(["screenshot-window", "--id", String(id)]);
    }

    Process {
        running: true
        command: ["niri", "msg", "--json", "event-stream"]
        stdout: SplitParser {
            onRead: line => {
                let ev;
                try {
                    ev = JSON.parse(line);
                } catch (e) {
                    return;
                }

                if (ev.WorkspacesChanged) {
                    root.workspaces = ev.WorkspacesChanged.workspaces.slice().sort((a, b) => (a.output || "").localeCompare(b.output || "") || a.idx - b.idx);
                } else if (ev.WorkspaceActivated) {
                    const {
                        id,
                        focused
                    } = ev.WorkspaceActivated;
                    const target = root.workspaces.find(w => w.id === id);
                    if (!target)
                        return;
                    root.workspaces = root.workspaces.map(w => Object.assign({}, w, {
                            is_active: w.output === target.output ? w.id === id : w.is_active,
                            is_focused: focused ? w.id === id : w.is_focused
                        }));
                } else if (ev.WindowsChanged) {
                    root.windows = ev.WindowsChanged.windows;
                } else if (ev.WindowOpenedOrChanged) {
                    const nw = ev.WindowOpenedOrChanged.window;
                    let list = root.windows;
                    if (nw.is_focused)
                        list = list.map(w => Object.assign({}, w, {
                                is_focused: false
                            }));
                    root.windows = list.some(w => w.id === nw.id) ? list.map(w => w.id === nw.id ? nw : w) : list.concat([nw]);
                } else if (ev.WindowClosed) {
                    root.windows = root.windows.filter(w => w.id !== ev.WindowClosed.id);
                } else if (ev.WindowFocusChanged) {
                    const fid = ev.WindowFocusChanged.id;   // null when nothing is focused
                    root.windows = root.windows.map(w => Object.assign({}, w, {
                            is_focused: w.id === fid
                        }));
                } else if (ev.WindowLayoutsChanged) {
                    const changes = {};
                    for (const [id, layout] of ev.WindowLayoutsChanged.changes)
                        changes[id] = layout;
                    root.windows = root.windows.map(w => changes[w.id] ? Object.assign({}, w, {
                            layout: changes[w.id]
                        }) : w);
                }
            }
        }
    }
}
