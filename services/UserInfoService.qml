pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    readonly property string username: Quickshell.env("USER") ?? ""
    readonly property string home: Quickshell.env("HOME") ?? ""

    property string fullName: ""
    property string hostname: ""
    readonly property string displayName: fullName !== "" ? fullName : username

    property string avatarPath: ""
    property string avatarSource: ""
    property bool avatarChecked: false

    readonly property var avatarCandidates: [home + "/.face", home + "/.face.icon", "/var/lib/AccountsService/icons/" + username]

    Process {
        running: true
        command: ["sh", "-c", "for f in \"$@\"; do [ -f \"$f\" ] && { echo \"$f\"; exit 0; }; done", "sh"].concat(root.avatarCandidates)
        stdout: StdioCollector {
            onStreamFinished: {
                root.avatarPath = text.trim();
                root.avatarSource = "file://" + root.avatarPath;
                root.avatarChecked = true;
            }
        }
    }

    // Full name lives in the 5th field of the passwd entry (before any commas)
    Process {
        running: true
        command: ["getent", "passwd", root.username]
        stdout: StdioCollector {
            onStreamFinished: {
                const f = text.trim().split(":");
                if (f.length > 4)
                    root.fullName = f[4].split(",")[0];
            }
        }
    }

    Process {
        running: true
        command: ["hostname"]
        stdout: StdioCollector {
            onStreamFinished: root.hostname = text.trim()
        }
    }
}
