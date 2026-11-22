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

        implicitHeight: 34
        color: "#cc1e2030"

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
