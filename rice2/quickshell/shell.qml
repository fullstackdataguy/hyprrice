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

        implicitHeight: 36
        color: "#e6232820"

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
