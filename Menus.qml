pragma Singleton
import Quickshell
import QtQuick

// Per-app global menus. Keys are lowercase Wayland app ids (`hyprctl clients` -> class).
// `shortcut` is passed to Hyprland `sendshortcut` as "MODS, key".
Singleton {
    readonly property var names: ({
        "kitty": "kitty",
        "firefox": "Firefox",
        "spotify": "Spotify",
        "neovide": "Neovide",
        "org.gnome.nautilus": "Files",
        "vicinae": "Vicinae"
    })

    function displayName(appId) {
        if (!appId) return "Desktop";
        return names[appId.toLowerCase()] ?? appId;
    }

    function forApp(appId) {
        return apps[appId] ?? [];
    }

    readonly property var apps: ({
        "kitty": [
            { label: "Shell", items: [
                { label: "New Window", key: "Ctrl Shift N", shortcut: "CTRL SHIFT, N" },
                { label: "New Tab", key: "Ctrl Shift T", shortcut: "CTRL SHIFT, T" },
                { sep: true },
                { label: "Close Tab", key: "Ctrl Shift Q", shortcut: "CTRL SHIFT, Q" },
                { label: "Close Window", key: "Ctrl Shift W", shortcut: "CTRL SHIFT, W" }
            ]},
            { label: "Edit", items: [
                { label: "Copy", key: "Ctrl Shift C", shortcut: "CTRL SHIFT, C" },
                { label: "Paste", key: "Ctrl Shift V", shortcut: "CTRL SHIFT, V" },
                { sep: true },
                { label: "Scrollback", key: "Ctrl Shift H", shortcut: "CTRL SHIFT, H" }
            ]},
            { label: "View", items: [
                { label: "Increase Font", key: "Ctrl Shift =", shortcut: "CTRL SHIFT, equal" },
                { label: "Decrease Font", key: "Ctrl Shift -", shortcut: "CTRL SHIFT, minus" },
                { sep: true },
                { label: "Reload Config", key: "Ctrl Shift F5", shortcut: "CTRL SHIFT, F5" }
            ]},
            { label: "Tabs", items: [
                { label: "Next Tab", key: "Ctrl Shift →", shortcut: "CTRL SHIFT, right" },
                { label: "Previous Tab", key: "Ctrl Shift ←", shortcut: "CTRL SHIFT, left" }
            ]},
            { label: "Help", items: [
                { label: "kitty Docs", key: "Ctrl Shift F1", shortcut: "CTRL SHIFT, F1" }
            ]}
        ],
        "firefox": [
            { label: "File", items: [
                { label: "New Tab", key: "Ctrl T", shortcut: "CTRL, T" },
                { label: "New Window", key: "Ctrl N", shortcut: "CTRL, N" },
                { sep: true },
                { label: "Close Tab", key: "Ctrl W", shortcut: "CTRL, W" },
                { label: "Quit", key: "Ctrl Q", shortcut: "CTRL, Q" }
            ]},
            { label: "Edit", items: [
                { label: "Undo", key: "Ctrl Z", shortcut: "CTRL, Z" },
                { label: "Copy", key: "Ctrl C", shortcut: "CTRL, C" },
                { label: "Paste", key: "Ctrl V", shortcut: "CTRL, V" },
                { sep: true },
                { label: "Find in Page", key: "Ctrl F", shortcut: "CTRL, F" }
            ]},
            { label: "View", items: [
                { label: "Zoom In", key: "Ctrl =", shortcut: "CTRL, equal" },
                { label: "Zoom Out", key: "Ctrl -", shortcut: "CTRL, minus" },
                { label: "Reset Zoom", key: "Ctrl 0", shortcut: "CTRL, 0" },
                { sep: true },
                { label: "Full Screen", key: "F11", shortcut: ", F11" }
            ]},
            { label: "History", items: [
                { label: "Show All History", key: "Ctrl Shift H", shortcut: "CTRL SHIFT, H" },
                { label: "Reopen Closed Tab", key: "Ctrl Shift T", shortcut: "CTRL SHIFT, T" }
            ]},
            { label: "Bookmarks", items: [
                { label: "Bookmark Page", key: "Ctrl D", shortcut: "CTRL, D" },
                { label: "Manage Bookmarks", key: "Ctrl Shift O", shortcut: "CTRL SHIFT, O" }
            ]}
        ],
        "spotify": [
            { label: "File", items: [
                { label: "Quit", key: "Ctrl Q", shortcut: "CTRL, Q" }
            ]},
            { label: "Playback", items: [
                { label: "Play / Pause", key: "Space", shortcut: ", space" },
                { label: "Next", key: "Ctrl →", shortcut: "CTRL, right" },
                { label: "Previous", key: "Ctrl ←", shortcut: "CTRL, left" }
            ]}
        ]
    })
}
