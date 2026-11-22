import QtQuick

Row {
    spacing: 12

    // ── Volume ────────────────────────────────────────────────────────────
    Text {
        id: volumeText
        text: "󰕾 ---%"
        color: "#00f0ff"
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

    // ── Separator ─────────────────────────────────────────────────────────
    Text {
        text: "│"
        color: "#2a2a3e"
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 12
        anchors.verticalCenter: parent.verticalCenter
    }

    // ── Network ───────────────────────────────────────────────────────────
    Text {
        id: networkText
        text: "󰤨 ---"
        color: "#6e6e82"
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
                    networkText.color = "#00f0ff"
                } else {
                    networkText.text = "󰤭 Offline"
                    networkText.color = "#ff2255"
                }
            }
        }

        Component.onCompleted: networkProcess.start()
    }
}
