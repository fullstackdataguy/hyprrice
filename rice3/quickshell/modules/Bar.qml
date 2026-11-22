import QtQuick
import QtQuick.Layouts

Item {
    id: bar
    anchors.fill: parent

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 14
        anchors.rightMargin: 14
        spacing: 0

        // ── LEFT: Snowflake + Workspaces ──────────────────────────────────
        Item {
            Layout.fillHeight: true
            Layout.preferredWidth: childrenRect.width

            Row {
                anchors.verticalCenter: parent.verticalCenter
                spacing: 10

                Text {
                    text: "❄"
                    color: "#89b4fa"
                    font.pixelSize: 14
                    anchors.verticalCenter: parent.verticalCenter
                }

                Loader {
                    anchors.verticalCenter: parent.verticalCenter
                    source: "Workspaces.qml"
                }
            }
        }

        // ── CENTER: Clock ─────────────────────────────────────────────────
        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            Loader {
                anchors.centerIn: parent
                source: "Clock.qml"
            }
        }

        // ── RIGHT: Visualizer + System Tray ───────────────────────────────
        Item {
            Layout.fillHeight: true
            Layout.preferredWidth: childrenRect.width

            Row {
                anchors.verticalCenter: parent.verticalCenter
                spacing: 14

                Loader { source: "AudioVisualizer.qml" }
                Loader { source: "SystemTray.qml" }
            }
        }
    }
}
