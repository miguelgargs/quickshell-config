import Quickshell.Io
import QtQuick
import QtQuick.Layouts

// CPU, RAM and network usage for the bar.
// Reads /proc/stat, /proc/meminfo and /proc/net/dev once per `interval`.
RowLayout {
    id: root
    spacing: 14
    // perfect

    // Style. The defaults follow Theme.qml.
    property color textColor: Theme.text
    property color labelColor: Theme.muted
    property string fontFamily: Theme.font
    property int fontSize: Theme.fontSize

    // Update interval in milliseconds
    property int interval: 1000

    // Interfaces that are not counted in the network speed
    property var ignoredInterfaces: /^(lo|veth|docker|br-|virbr)/

    // Current values (read-only in practice)
    property real cpuPercent: 0
    property real memPercent: 0
    property real rxMbit: 0
    property real txMbit: 0

    // Previous samples
    property var _prevCpu: null
    property var _prevNet: null

    function pad(str, width) {
        return String(str).padStart(width, " ")
    }

    function label(name) {
        return "<font color=\"" + root.labelColor + "\">" + name + "</font>"
    }

    function parseCpu(text) {
        const line = text.split("\n", 1)[0]
        const f = line.trim().split(/\s+/).slice(1).map(Number)
        const idle = f[3] + (f[4] || 0)   // idle + iowait
        let total = 0
        for (let i = 0; i < 8 && i < f.length; i++)
            total += f[i]

        if (root._prevCpu) {
            const dTotal = total - root._prevCpu.total
            const dIdle = idle - root._prevCpu.idle
            if (dTotal > 0)
                root.cpuPercent = 100 * (dTotal - dIdle) / dTotal
        }
        root._prevCpu = { total: total, idle: idle }
    }

    function parseMem(text) {
        const get = key => {
            const m = text.match(new RegExp("^" + key + ":\\s+(\\d+)", "m"))
            return m ? Number(m[1]) : 0
        }
        const total = get("MemTotal")
        const avail = get("MemAvailable")
        if (total > 0)
            root.memPercent = 100 * (total - avail) / total
    }

    function parseNet(text) {
        let rx = 0
        let tx = 0
        const lines = text.split("\n").slice(2)   // skip the 2 header lines
        for (const line of lines) {
            const idx = line.indexOf(":")
            if (idx < 0)
                continue
            const name = line.slice(0, idx).trim()
            if (root.ignoredInterfaces.test(name))
                continue
            const f = line.slice(idx + 1).trim().split(/\s+/)
            rx += Number(f[0])   // bytes received
            tx += Number(f[8])   // bytes sent
        }

        const now = Date.now()
        if (root._prevNet) {
            const dt = (now - root._prevNet.t) / 1000
            if (dt > 0) {
                root.rxMbit = Math.max(0, (rx - root._prevNet.rx) * 8 / 1e6 / dt)
                root.txMbit = Math.max(0, (tx - root._prevNet.tx) * 8 / 1e6 / dt)
            }
        }
        root._prevNet = { rx: rx, tx: tx, t: now }
    }

    FileView {
        id: statFile
        path: "/proc/stat"
        onLoaded: root.parseCpu(text())
    }

    FileView {
        id: memFile
        path: "/proc/meminfo"
        onLoaded: root.parseMem(text())
    }

    FileView {
        id: netFile
        path: "/proc/net/dev"
        onLoaded: root.parseNet(text())
    }

    Timer {
        interval: root.interval
        running: true
        repeat: true
        onTriggered: {
            statFile.reload()
            memFile.reload()
            netFile.reload()
        }
    }

    Text {
        textFormat: Text.StyledText
        color: root.textColor
        font.family: root.fontFamily
        font.pixelSize: root.fontSize
        text: root.label("CPU") + " " + root.pad(Math.round(root.cpuPercent), 3) + "%"
    }

    Text {
        textFormat: Text.StyledText
        color: root.textColor
        font.family: root.fontFamily
        font.pixelSize: root.fontSize
        text: root.label("RAM") + " " + root.pad(Math.round(root.memPercent), 3) + "%"
    }

    Text {
        textFormat: Text.StyledText
        color: root.textColor
        font.family: root.fontFamily
        font.pixelSize: root.fontSize
        text: root.label("↓") + " " + root.pad(root.rxMbit.toFixed(1), 6)
            + " " + root.label("↑") + " " + root.pad(root.txMbit.toFixed(1), 6)
            + " " + root.label("Mbit/s")
    }
}
