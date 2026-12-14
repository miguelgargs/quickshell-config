import Quickshell
import QtQuick

// yyyy-MM-dd  CW ww  |  hh:mm (TZ)
Row {
    height: 24
    spacing: 10

    SystemClock { id: clock; precision: SystemClock.Minutes }

    function isoWeek(d) {
        const t = new Date(Date.UTC(d.getFullYear(), d.getMonth(), d.getDate()));
        const day = t.getUTCDay() || 7;
        t.setUTCDate(t.getUTCDate() + 4 - day);
        const y = new Date(Date.UTC(t.getUTCFullYear(), 0, 1));
        return Math.ceil(((t - y) / 86400000 + 1) / 7);
    }

    BarText { text: Qt.formatDateTime(clock.date, "yyyy-MM-dd") }
    BarText { text: "CW " + isoWeek(clock.date); color: Theme.muted }
    BarText { text: "م"; color: Theme.faint; font.weight: Font.Medium}
    BarText { text: Qt.formatDateTime(clock.date, "hh:mm"); font.weight: Font.Medium }
    BarText { text: "(" + Qt.formatDateTime(clock.date, "t") + ")"; color: Theme.muted }
}
