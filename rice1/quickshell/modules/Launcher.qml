import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Io

Scope {
    id: launcherScope
    property bool isOpen: false

    IpcHandler {
        target: "launcher"

        function toggle(): void {
            launcherScope.isOpen = !launcherScope.isOpen
            if (launcherScope.isOpen) {
                searchInput.text = ""
                searchInput.forceActiveFocus()
            }
        }

        function open(): void {
            launcherScope.isOpen = true
            searchInput.text = ""
            searchInput.forceActiveFocus()
        }

        function close(): void {
            launcherScope.isOpen = false
        }
    }

    PanelWindow {
        id: launcherWindow
        visible: launcherScope.isOpen

        anchors {
            top: true
            bottom: true
            left: true
            right: true
        }

        color: "#aa050508"

        WlrLayershell {
            namespace: "quickshell-launcher"
            layer: WlrLayer.Overlay
            keyboardFocus: launcherScope.isOpen ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
        }

        // Close when clicking outside modal box
        MouseArea {
            anchors.fill: parent
            onClicked: launcherScope.isOpen = false
        }

        // Modal container
        Rectangle {
            id: modalBox
            width: 580
            height: 520
            anchors.centerIn: parent
            color: "#12121a"
            radius: 10
            border.color: "#00f0ff"
            border.width: 2

            MouseArea {
                anchors.fill: parent
                // prevent backdrop click
            }

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 16
                spacing: 12

                // Search Bar
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 44
                    color: "#0a0a0f"
                    radius: 8
                    border.color: searchInput.activeFocus ? "#00f0ff" : "#2a2a3e"
                    border.width: 1

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 12
                        anchors.rightMargin: 12
                        spacing: 10

                        Text {
                            text: ""
                            color: "#00f0ff"
                            font.family: "JetBrainsMono Nerd Font"
                            font.pixelSize: 14
                        }

                        TextInput {
                            id: searchInput
                            Layout.fillWidth: true
                            color: "#e0e0e8"
                            font.family: "JetBrainsMono Nerd Font"
                            font.pixelSize: 13
                            clip: true

                            Text {
                                text: "Search applications..."
                                color: "#6e6e82"
                                font.family: "JetBrainsMono Nerd Font"
                                font.pixelSize: 13
                                visible: !searchInput.text && !searchInput.activeFocus
                            }

                            Keys.onEscapePressed: launcherScope.isOpen = false
                            Keys.onDownPressed: appList.incrementCurrentIndex()
                            Keys.onUpPressed: appList.decrementCurrentIndex()
                            Keys.onReturnPressed: {
                                if (filteredModel.count > 0 && appList.currentItem) {
                                    appList.currentItem.launch()
                                }
                            }
                        }
                    }
                }

                // Application List
                ListView {
                    id: appList
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    clip: true
                    spacing: 4
                    highlightFollowsCurrentItem: true

                    model: ScriptModel {
                        id: filteredModel
                        values: {
                            var query = searchInput.text.toLowerCase().trim()
                            var apps = DesktopEntries.applications.values
                            if (!query) return apps
                            return apps.filter(function(app) {
                                return (app.name && app.name.toLowerCase().indexOf(query) !== -1) ||
                                       (app.genericName && app.genericName.toLowerCase().indexOf(query) !== -1) ||
                                       (app.comment && app.comment.toLowerCase().indexOf(query) !== -1)
                            })
                        }
                    }

                    delegate: Rectangle {
                        id: appItem
                        required property var modelData
                        required property int index

                        width: appList.width
                        height: 48
                        radius: 6
                        color: ListView.isCurrentItem ? "#1a1a2e" : (mouseArea.containsMouse ? "#161622" : "transparent")
                        border.color: ListView.isCurrentItem ? "#00f0ff" : "transparent"
                        border.width: 1

                        function launch() {
                            modelData.execute()
                            launcherScope.isOpen = false
                        }

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 10
                            anchors.rightMargin: 10
                            spacing: 12

                            Image {
                                source: modelData.icon ? "image://icon/" + modelData.icon : ""
                                Layout.preferredWidth: 28
                                Layout.preferredHeight: 28
                                Layout.alignment: Qt.AlignVCenter
                            }

                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 2

                                Text {
                                    text: modelData.name || "Unknown"
                                    color: ListView.isCurrentItem ? "#00f0ff" : "#e0e0e8"
                                    font.family: "JetBrainsMono Nerd Font"
                                    font.bold: true
                                    font.pixelSize: 13
                                    elide: Text.ElideRight
                                    Layout.fillWidth: true
                                }

                                Text {
                                    text: modelData.comment || modelData.genericName || ""
                                    color: "#6e6e82"
                                    font.family: "JetBrainsMono Nerd Font"
                                    font.pixelSize: 10
                                    elide: Text.ElideRight
                                    Layout.fillWidth: true
                                    visible: text.length > 0
                                }
                            }
                        }

                        MouseArea {
                            id: mouseArea
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: appItem.launch()
                        }
                    }
                }
            }
        }
    }
}
