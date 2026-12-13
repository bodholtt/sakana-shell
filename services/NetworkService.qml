pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    property string iface: ""
    property string ip: ""
    property int prefix: 0
    property string netmask: ""
    property string type: "disconnected"   // wifi | ethernet | linked | disconnected

    readonly property bool connected: type === "wifi" || type === "ethernet"

    // Same formats as the Waybar config
    readonly property string label: {
        switch (type) {
        case "wifi":     return "󰤨 " + ip + "/" + prefix;
        case "ethernet": return "󰈀 " + ip + "/" + prefix;
        case "linked":   return "󰈀 " + iface + " (No IP)";
        default:         return "󰖪";
        }
    }

    function maskFromPrefix(p) {
        const octets = [];
        for (let i = 0; i < 4; i++) {
            const bits = Math.max(0, Math.min(8, p - i * 8));
            octets.push(256 - Math.pow(2, 8 - bits));
        }
        return octets.join(".");
    }

    function reset() {
        iface = ""; ip = ""; prefix = 0; netmask = ""; type = "disconnected";
    }

    function kindOf(name) {
        return /^(wl|wlan)/.test(name) ? "wifi" : "ethernet";
    }

    Process {
        id: query
        running: true
        command: ["ip", "-j", "addr", "show"]
        stdout: StdioCollector {
            onStreamFinished: {
                let data = [];
                try { data = JSON.parse(text); } catch (e) { root.reset(); return; }

                const virtual = /^(lo|docker|veth|br-|virbr|tailscale|wg|tun)/;
                const up = data.filter(i => !virtual.test(i.ifname) && i.operstate === "UP");

                const getV4 = i => (i.addr_info || []).find(a =>
                    a.family === "inet" && a.scope === "global");

                // 1. an up interface that has an IPv4 address
                const withIp = up.find(i => getV4(i));
                if (withIp) {
                    const a = getV4(withIp);
                    root.iface = withIp.ifname;
                    root.ip = a.local;
                    root.prefix = a.prefixlen;
                    root.netmask = root.maskFromPrefix(a.prefixlen);
                    root.type = root.kindOf(withIp.ifname);
                    return;
                }

                // 2. link is up but no IP yet
                if (up.length > 0) {
                    root.reset();
                    root.iface = up[0].ifname;
                    root.type = "linked";
                    return;
                }

                // 3. nothing
                root.reset();
            }
        }
    }

    Timer {
        id: debounce
        interval: 300
        onTriggered: query.running = true
    }

    Process {
        running: true
        command: ["ip", "monitor", "address", "link"]
        stdout: SplitParser { onRead: debounce.restart() }
    }
}