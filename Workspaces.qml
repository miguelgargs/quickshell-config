import Quickshell
import Quickshell.Hyprland
import QtQuick

Row {
    id: root
    property var targetScreen
    property int count: 6
    readonly property var monitor: Hyprland.monitorFor(targetScreen)
    readonly property int activeId: monitor?.activeWorkspace?.id ?? 1

    height: 24
    spacing: 4

    Repeater {
        model: root.count

        Rectangle {
            id: ws
            required property int index
            readonly property int wsId: index + 1
            readonly property bool active: wsId === root.activeId
            readonly property bool occupied: Hyprland.workspaces.values.some(w => w.id === ws.wsId)

            anchors.verticalCenter: parent.verticalCenter
            width: active ? Math.max(30, label.implicitWidth + 20) : 20
            height: 20
            color: active ? Theme.accent : (mouse.containsMouse ? Theme.hover : "transparent")
            Behavior on width { NumberAnimation { duration: 120; easing.type: Easing.OutCubic } }

            BarText {
                id: label
                anchors.centerIn: parent
                height: 20
                text: ws.wsId
                font.pixelSize: Theme.smallSize
                font.weight: ws.active ? Font.DemiBold : Font.Normal
                color: ws.active ? Theme.accentText : (ws.occupied ? Theme.text : Theme.faint)
            }

            MouseArea {
                id: mouse
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: Hyprland.dispatch(`hl.dsp.focus({ workspace = "${ws.wsId}" })`)
            }
        }
    }

    WheelHandler {
        onWheel: e => {
            const direction = e.angleDelta.y > 0 ? "r-1" : "r+1"
            Hyprland.dispatch(`hl.dsp.focus({ workspace = "${direction}" })`)
        }
    }
}
