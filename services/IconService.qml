pragma Singleton
import Quickshell

Singleton {
    // lowercase app_id -> icon name, for apps whose IDs don't match their icons
    readonly property var overrides: ({
        "codium": "vscodium",
        "vscodium": "vscodium"
    })

    function resolve(name) {
        if (!name) return "";
        if (name.startsWith("/")) return "file://" + name;   // absolute path in .desktop file
        return Quickshell.iconPath(name, true);               // "" if not found
    }

    function forApp(appId) {
        if (!appId) return Quickshell.iconPath("application-x-executable");

        // 1. manual override
        const o = overrides[appId.toLowerCase()];
        if (o) { const p = resolve(o); if (p) return p; }

        // 2. icon from the matching .desktop file
        const entry = DesktopEntries.heuristicLookup(appId);
        if (entry) { const p = resolve(entry.icon); if (p) return p; }

        // 3. app_id as icon name, then generic fallback
        return Quickshell.iconPath(appId, "application-x-executable");
    }
}