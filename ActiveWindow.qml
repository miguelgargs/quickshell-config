import Quickshell.Wayland
import QtQuick

Row {
    readonly property var win: ToplevelManager.activeToplevel
    readonly property bool hasWindow: win !== null && win.activated

    height: 24
    spacing: 8

    BarText {
        text: hasWindow ? Menus.displayName(win.appId) : "Desktop"
        font.weight: Font.Medium
    }
    BarText {
        visible: hasWindow && text.length > 0
        text: win?.title ?? ""
        color: Theme.muted
        width: Math.min(implicitWidth, Theme.maxTitleWidth)
        elide: Text.ElideRight
    }
}
