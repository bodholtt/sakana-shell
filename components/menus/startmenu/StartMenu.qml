import Quickshell
import Quickshell.Io
import QtQuick
import qs.services
import qs.components
import qs.components.generic
import qs.components.menus

ExpandingMenu {
    id: menu
    implicitWidth: 240
    padding: 0

    anchor.edges: Edges.Top | Edges.Right
    anchor.gravity: Edges.Top | Edges.Left

    function open(path: string) {
        menu.visible = false;
        Quickshell.execDetached(["xdg-open", path]);
    }

    Column {
        width: parent.width

        UserBanner {}

        MenuHeader {
            text: "Files"
        }
        MenuEntry {
            icon: ""
            text: "Home"
            onTriggered: menu.open(UserInfoService.home)
        }
        MenuEntry {
            icon: "󱔗"
            text: "Documents"
            onTriggered: menu.open(UserInfoService.home + "/Documents")
        }
        MenuEntry {
            icon: ""
            text: "Downloads"
            onTriggered: menu.open(UserInfoService.home + "/Downloads")
        }
        MenuEntry {
            icon: ""
            text: "Pictures"
            onTriggered: menu.open(UserInfoService.home + "/Pictures")
        }

        MenuHeader {
            text: "Programs"
        }
        MenuEntry {
            icon: "󰖟"
            text: "Browser"
            onTriggered: {
                menu.close();
                browserLookup.running = true;
            }
        }
        MenuEntry {
            icon: ""
            text: "Terminal"
            onTriggered: {
                menu.close();
                Quickshell.execDetached(["xdg-terminal-exec"]);
            }
        }

        MenuHeader {
            text: "Session"
        }
        MenuEntry {
            icon: ""
            text: "Log out"
            onTriggered: {
                menu.visible = false;
                Quickshell.execDetached(["niri", "msg", "action", "quit", "--skip-confirmation"]);
            }
        }
        MenuEntry {
            icon: ""
            text: "Reboot"
            onTriggered: {
                menu.visible = false;
                Quickshell.execDetached(["systemctl", "reboot"]);
            }
        }
        MenuEntry {
            icon: "⏻"
            text: "Shut down"
            onTriggered: {
                menu.visible = false;
                Quickshell.execDetached(["systemctl", "poweroff"]);
            }
        }

        Item {
            width: parent.width
            height: 4
        }
    }

    Process {
        id: browserLookup
        command: ["xdg-mime", "query", "default", "x-scheme-handler/https"]
        stdout: StdioCollector {
            onStreamFinished: {
                const id = text.trim().replace(/\.desktop$/, "");
                const entry = DesktopEntries.heuristicLookup(id);
                if (entry)
                    entry.execute();
                else
                    console.log("no desktop entry for default browser:", JSON.stringify(text));
            }
        }
    }
}
