//@ pragma UseQApplication
import Quickshell
import Quickshell.Io
import QtQuick

ShellRoot {
    Variants {
        model: Quickshell.screens
        Bar {}
    }

    // qs ipc call theme toggle
    IpcHandler {
        target: "theme"
        function toggle(): void { Theme.dark = !Theme.dark }
        function dark(): void { Theme.dark = true }
        function light(): void { Theme.dark = false }
    }
}
