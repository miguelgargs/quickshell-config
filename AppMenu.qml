import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import QtQuick

// Global menu. Wayland apps don't export their menus, so each app's menu is
// defined in Menus.qml and items fire the app's own shortcut via Hyprland's
// `sendshortcut` dispatcher.
Row {
    id: root
    required property var bar

    readonly property var win: ToplevelManager.activeToplevel
    readonly property string appId: (win && win.activated) ? (win.appId ?? "").toLowerCase() : ""
    readonly property var menus: Menus.forApp(appId)
    property int openIndex: -1

    height: 24
    spacing: 2
    onAppIdChanged: openIndex = -1

    function trigger(item) {
        openIndex = -1;
        if (item.shortcut)
            Qt.callLater(() => Hyprland.dispatch("sendshortcut " + item.shortcut + ", activewindow"));
    }

    Repeater {
        id: rep
        model: root.menus

        Rectangle {
            id: btn
            required property var modelData
            required property int index
            readonly property bool open: root.openIndex === index
            readonly property bool lit: open || ma.containsMouse

            height: 24
            width: lbl.implicitWidth + 18
            color: lit ? Theme.hover : "transparent"

            BarText {
                id: lbl
                anchors.centerIn: parent
                text: btn.modelData.label
                color: btn.lit ? Theme.text : Theme.muted
            }

            MouseArea {
                id: ma
                anchors.fill: parent
                hoverEnabled: true
                onClicked: root.openIndex = btn.open ? -1 : btn.index
                // menubar behaviour: once a menu is open, hovering switches menus
                onContainsMouseChanged: if (containsMouse && root.openIndex >= 0) root.openIndex = btn.index
            }
        }
    }

    PopupWindow {
        id: popup
        readonly property var menu: root.openIndex >= 0 ? root.menus[root.openIndex] : null
        readonly property Item anchorItem: root.openIndex >= 0 ? rep.itemAt(root.openIndex) : null

        visible: menu !== null
        anchor.window: root.bar
        anchor.rect.x: anchorItem ? anchorItem.mapToItem(null, 0, 0).x : 0
        anchor.rect.y: Theme.barHeight + 4
        implicitWidth: 260
        implicitHeight: col.implicitHeight + 10
        color: "transparent"

        Rectangle {
            anchors.fill: parent
            color: Theme.popupBg
            border.width: 1
            border.color: Theme.border

            Column {
                id: col
                anchors { fill: parent; margins: 5 }

                Repeater {
                    model: popup.menu ? popup.menu.items : []

                    Rectangle {
                        id: row
                        required property var modelData
                        readonly property bool sep: modelData.sep === true

                        width: col.width
                        height: sep ? 9 : 30
                        color: !sep && rowMa.containsMouse ? Theme.hover : "transparent"

                        Rectangle {
                            visible: row.sep
                            anchors.verticalCenter: parent.verticalCenter
                            width: parent.width; height: 1
                            color: Theme.border
                        }
                        BarText {
                            visible: !row.sep
                            anchors { left: parent.left; leftMargin: 10; verticalCenter: parent.verticalCenter }
                            text: row.modelData.label ?? ""
                        }
                        BarText {
                            visible: !row.sep
                            anchors { right: parent.right; rightMargin: 10; verticalCenter: parent.verticalCenter }
                            text: row.modelData.key ?? ""
                            color: Theme.muted
                        }
                        MouseArea {
                            id: rowMa
                            anchors.fill: parent
                            enabled: !row.sep
                            hoverEnabled: true
                            onClicked: root.trigger(row.modelData)
                        }
                    }
                }
            }
        }
    }

    HyprlandFocusGrab {
        windows: [popup, root.bar]
        active: popup.visible
        onCleared: root.openIndex = -1
    }
}
