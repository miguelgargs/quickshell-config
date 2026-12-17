import Quickshell
import QtQuick
import Quickshell.Io
import Quickshell.Hyprland

Row {
    id: root
    height: 24
    spacing: 10

    BarText { id: kb_layout; text: "es" }
    
    property string layout: "Unknown"
    readonly property var layoutCodes: ({
    "English": "EN",
    "Spanish": "ES",
    "German": "DE",
    "Russian": "RU"
})

    Process {
        running: true
        command: ["hyprctl", "-j", "devices"]

        stdout: StdioCollector {
            onStreamFinished: {
                const devices = JSON.parse(text);
                const keyboard = devices.keyboards.find(k => k.main);

                if (keyboard)
                    kb_layout.text = keyboard.active_keymap;
            }
        }
    }

    Connections {
        target: Hyprland
        // estoy seguro de que esto se puede optimizar más de lo que está
        function onRawEvent(event) {
            if (event.name === "activelayout") {
                const args = event.parse(2);
                kb_layout.text = args[1];
            }
        }
    }    
}
