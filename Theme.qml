pragma Singleton
import Quickshell
import QtQuick

Singleton {
    property bool dark: true

    readonly property color bg:       dark ? Qt.rgba(0, 0, 0, 0.85)       : Qt.rgba(1, 1, 1, 0.88)
    readonly property color popupBg:  dark ? Qt.rgba(0.04, 0.04, 0.04, 0.97) : Qt.rgba(1, 1, 1, 0.98)
    readonly property color border:   dark ? Qt.rgba(1, 1, 1, 0.18)       : Qt.rgba(0, 0, 0, 0.14)
    readonly property color hover:    dark ? Qt.rgba(1, 1, 1, 0.10)       : Qt.rgba(0, 0, 0, 0.05)
    readonly property color text:     dark ? "#f2f2f2" : "#1a1b20"
    readonly property color muted:    dark ? "#98989d" : "#5e5e63"
    readonly property color faint:    dark ? "#6e6e73" : "#8e8e93"
    readonly property color accent:   dark ? "#0a84ff" : "#007aff"
    readonly property color accentText: "#ffffff"

    readonly property string font: "Berkeley Mono"
    readonly property int fontSize: 16
    readonly property int smallSize: 14

    readonly property int barHeight: 32
    readonly property int gapTop: 8
    readonly property int gapSide: 12
    readonly property int maxTitleWidth: 360
}
