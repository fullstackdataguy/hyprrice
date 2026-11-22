import QtQuick

Item {
    width: clockText.width
    height: clockText.height

    Text {
        id: clockText
        text: Qt.formatTime(new Date(), "HH:mm")
        color: "#00f0ff"
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 13
        font.bold: true
        font.letterSpacing: 1.5

        Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: {
                clockText.text = Qt.formatTime(new Date(), "HH:mm")
            }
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
