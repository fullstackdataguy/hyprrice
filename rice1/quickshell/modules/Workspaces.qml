import QtQuick

Row {
    id: workspaces
    spacing: 6

    property int activeWorkspace: 1
    property var occupiedWorkspaces: []

    // Poll hyprctl for active workspace
    Timer {
        interval: 250
        running: true
        repeat: true
        onTriggered: {
            workspaceProcess.start()
        }
    }

    Process {
        id: workspaceProcess
        command: ["hyprctl", "activeworkspace", "-j"]
        onFinished: function(exitCode, stdout) {
            if (exitCode === 0 && stdout.length > 0) {
                try {
                    var data = JSON.parse(stdout)
                    workspaces.activeWorkspace = data.id || 1
                } catch(e) {}
            }
        }
    }

    Process {
        id: occupiedProcess
        command: ["hyprctl", "workspaces", "-j"]
        onFinished: function(exitCode, stdout) {
            if (exitCode === 0 && stdout.length > 0) {
                try {
                    var data = JSON.parse(stdout)
                    var ids = []
                    for (var i = 0; i < data.length; i++) {
                        ids.push(data[i].id)
                    }
                    workspaces.occupiedWorkspaces = ids
                } catch(e) {}
            }
        }
    }

    Timer {
        interval: 500
        running: true
        repeat: true
        onTriggered: occupiedProcess.start()
    }

    Repeater {
        model: 9

        Rectangle {
            width: workspaces.activeWorkspace === (index + 1) ? 20 : 8
            height: 8
            radius: 4
            color: {
                var ws = index + 1
                if (ws === workspaces.activeWorkspace) return "#00f0ff"
                if (workspaces.occupiedWorkspaces.indexOf(ws) >= 0) return "#7b2ff7"
                return "#2a2a3e"
            }

            Behavior on width { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
            Behavior on color { ColorAnimation { duration: 200 } }

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: {
                    switchProcess.command = ["hyprctl", "dispatch", "hl.dsp.focus({ workspace = " + (index + 1) + " })"]
                    switchProcess.start()
                }
            }
        }
    }

    Process {
        id: switchProcess
    }
}
