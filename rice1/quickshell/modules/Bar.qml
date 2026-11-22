import QtQuick
import QtQuick.Layouts

Item {
    id: bar
    anchors.fill: parent

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        spacing: 0

        // ── LEFT: Workspaces ──────────────────────────────────────────────
        Item {
            Layout.fillHeight: true
            Layout.preferredWidth: childrenRect.width

            Loader {
                anchors.verticalCenter: parent.verticalCenter
                source: "Workspaces.qml"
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

        // ── RIGHT: System Tray + Audio Visualizer ─────────────────────────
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
