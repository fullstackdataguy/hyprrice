import QtQuick
import Quickshell

ShellRoot {
    id: root

    PanelWindow {
        id: topBar

        anchors {
            top: true
            left: true
            right: true
        }

        implicitHeight: 32
        color: "#e6121214"

        // Load the bar component
        Loader {
            anchors.fill: parent
            source: "modules/Bar.qml"
        }
    }

    // Native Quickshell Application Launcher
    Loader {
        source: "modules/Launcher.qml"
    }
}
