import QtQuick

Row {
    spacing: 12

    // ── Volume ────────────────────────────────────────────────────────────
    Text {
        id: volumeText
        text: "󰕾 ---%"
        color: "#8fbc5a"
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 12

        Timer {
            interval: 2000
            running: true
            repeat: true
            onTriggered: volumeProcess.start()
        }

        Process {
            id: volumeProcess
            command: ["bash", "-c", "wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null"]
            onFinished: function(exitCode, stdout) {
                if (exitCode === 0 && stdout.length > 0) {
                    var parts = stdout.trim().split(" ")
                    if (parts.length >= 2) {
                        var vol = Math.round(parseFloat(parts[1]) * 100)
                        var muted = stdout.indexOf("MUTED") >= 0
                        var icon = muted ? "󰝟" : (vol >= 70 ? "󰕾" : (vol >= 30 ? "󰖀" : "󰕿"))
                        volumeText.text = icon + " " + (muted ? "Mute" : vol + "%")
                    }
                }
            }
        }

        Component.onCompleted: volumeProcess.start()
    }

    Text {
        text: "│"
        color: "#3a4035"
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 12
        anchors.verticalCenter: parent.verticalCenter
    }

    // ── Network ───────────────────────────────────────────────────────────
    Text {
        id: networkText
        text: "󰤨 ---"
        color: "#7a7768"
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 12

        Timer {
            interval: 5000
            running: true
            repeat: true
            onTriggered: networkProcess.start()
        }

        Process {
            id: networkProcess
            command: ["bash", "-c", "nmcli -t -f DEVICE,STATE,CONNECTION device 2>/dev/null | grep connected | head -1"]
            onFinished: function(exitCode, stdout) {
                if (exitCode === 0 && stdout.trim().length > 0) {
                    var parts = stdout.trim().split(":")
                    var name = parts.length >= 3 ? parts[2] : "Connected"
                    networkText.text = "󰤨 " + name
                    networkText.color = "#8fbc5a"
                } else {
                    networkText.text = "󰤭 Offline"
                    networkText.color = "#c76b4a"
                }
            }
        }

        Component.onCompleted: networkProcess.start()
    }
}
