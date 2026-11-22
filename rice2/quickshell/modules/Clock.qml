import QtQuick

Item {
    width: clockText.width
    height: clockText.height

    Text {
        id: clockText
        text: formatTime()
        color: "#d4a053"
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 13
        font.bold: true
        font.letterSpacing: 1.0

        function formatTime() {
            var d = new Date()
            var h = d.getHours()
            var m = d.getMinutes()
            var ap = h >= 12 ? "PM" : "AM"
            h = h % 12
            if (h === 0) h = 12
            return h + ":" + (m < 10 ? "0" + m : m) + " " + ap
        }

        Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: clockText.text = clockText.formatTime()
        }

        ToolTip {
            id: dateTooltip
            visible: mouseArea.containsMouse
            text: Qt.formatDate(new Date(), "dddd, MMMM d yyyy")
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 11
        }

        MouseArea {
            id: mouseArea
            anchors.fill: parent
            hoverEnabled: true
        }
    }
}
