import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Services.Pipewire
import Quickshell.Services.UPower
import Quickshell.Widgets
import QtQuick

Row {
    id: root
    required property var bar
    property bool expanded: true

    readonly property var sink: Pipewire.defaultAudioSink
    readonly property var battery: UPower.displayDevice

    height: 24
    spacing: 2

    PwObjectTracker { objects: [root.sink] }

    Row {
        visible: root.expanded
        height: 24
        spacing: 2

        // StatusNotifier items (nm-applet, blueman, etc.)
        Repeater {
            model: SystemTray.items

            Rectangle {
                id: item
                required property SystemTrayItem modelData
                width: 24; height: 24
                color: ima.containsMouse ? Theme.hover : "transparent"

                IconImage {
                    anchors.centerIn: parent
                    implicitSize: 16
                    source: item.modelData.icon
                }

                MouseArea {
                    id: ima
                    anchors.fill: parent
                    hoverEnabled: true
                    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
                    onClicked: mouse => {
                        const it = item.modelData;
                        if (mouse.button === Qt.LeftButton && !it.onlyMenu) it.activate();
                        else if (mouse.button === Qt.MiddleButton) it.secondaryActivate();
                        else if (it.hasMenu) {
                            const p = item.mapToItem(null, 0, Theme.barHeight);
                            it.display(root.bar, p.x, p.y);
                        }
                    }
                }
            }
        }

        // Volume: click to mute, scroll to change
        Rectangle {
            visible: root.sink !== null
            width: 24; height: 24
            color: vma.containsMouse ? Theme.hover : "transparent"

            IconImage {
                anchors.centerIn: parent
                implicitSize: 16
                source: Quickshell.iconPath(root.sink?.audio?.muted ? "audio-volume-muted-symbolic" : "audio-volume-high-symbolic")
            }
            MouseArea {
                id: vma
                anchors.fill: parent
                hoverEnabled: true
                onClicked: if (root.sink?.audio) root.sink.audio.muted = !root.sink.audio.muted
                onWheel: w => {
                    if (!root.sink?.audio) return;
                    const v = root.sink.audio.volume + (w.angleDelta.y > 0 ? 0.05 : -0.05);
                    root.sink.audio.volume = Math.max(0, Math.min(1, v));
                }
            }
        }

        // Battery
        Rectangle {
            visible: root.battery?.isLaptopBattery ?? false
            width: batRow.implicitWidth + 16; height: 24
            color: "transparent"

            Row {
                id: batRow
                anchors.centerIn: parent
                spacing: 6
                readonly property real pct: {
                    const p = root.battery?.percentage ?? 0;
                    return p <= 1 ? p * 100 : p;
                }

                Item {
                    width: 24; height: 12
                    anchors.verticalCenter: parent.verticalCenter
                    Rectangle {
                        width: 22; height: 12
                        color: "transparent"
                        border.width: 1.5; border.color: Theme.text
                        Rectangle {
                            x: 2.5; y: 2.5
                            height: 7
                            width: Math.max(1, 17 * batRow.pct / 100)
                            color: root.battery?.state === UPowerDeviceState.Charging ? Theme.accent : Theme.text
                        }
                    }
                    Rectangle { x: 22.5; y: 4; width: 1.5; height: 4; color: Theme.text }
                }
                BarText {
                    text: Math.round(batRow.pct) + "%"
                    font.pixelSize: Theme.smallSize
                }
            }
        }

        Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            width: 1; height: 16
            color: Theme.border
        }
        Item { width: 4; height: 1 }
    }

    // Collapse / expand
    Rectangle {
        width: 24; height: 24
        color: tma.containsMouse ? Theme.hover : "transparent"
        BarText {
            anchors.centerIn: parent
            text: root.expanded ? "›" : "‹"
            color: Theme.muted
        }
        MouseArea {
            id: tma
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: root.expanded = !root.expanded
        }
    }
}
