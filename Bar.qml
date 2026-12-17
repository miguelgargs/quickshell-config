import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts

PanelWindow {
    id: bar
    required property var modelData
    screen: modelData
    
    anchors { top: true; left: true; right: true }
    margins { top: Theme.gapTop; left: Theme.gapSide; right: Theme.gapSide }
    implicitHeight: Theme.barHeight
    color: "transparent"
    WlrLayershell.namespace: "quickshell-bar"

    Rectangle {
        anchors.fill: parent
        color: Theme.bg
        border.width: 1
        border.color: Theme.border

        RowLayout {
            anchors { left: parent.left; leftMargin: 8; verticalCenter: parent.verticalCenter }
            spacing: 0

            Workspaces { targetScreen: bar.screen }
            Rectangle {
                Layout.leftMargin: 12; Layout.rightMargin: 12
                implicitWidth: 1; implicitHeight: 16
                color: Theme.border
            }
            ActiveWindow {}
            AppMenu { Layout.leftMargin: 12; bar: bar }
        }

        Clock { anchors.centerIn: parent }

        // Should display the curr locale
        KeyboardLayout { anchors {right: systemstats.left; rightMargin: 16; verticalCenter: parent.verticalCenter }}

        SystemStats {
            id: systemstats
            anchors { right: tray.left; rightMargin: 16; verticalCenter: parent.verticalCenter }
        }


        Tray {
            id: tray
            anchors { right: parent.right; rightMargin: 8; verticalCenter: parent.verticalCenter }
            bar: bar
        }
    }
}
