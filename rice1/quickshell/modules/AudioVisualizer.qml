import QtQuick

Row {
    id: visualizer
    spacing: 2
    height: 18

    property var barHeights: [4, 8, 12, 8, 4]

    Timer {
        interval: 100
        running: true
        repeat: true
        onTriggered: {
            var newHeights = []
            for (var i = 0; i < 5; i++) {
                newHeights.push(3 + Math.random() * 13)
            }
            visualizer.barHeights = newHeights
        }
    }

    Repeater {
        model: 5

        Rectangle {
            width: 3
            height: visualizer.barHeights[index] || 4
            radius: 1.5
            color: {
                var colors = ["#00f0ff", "#5a8fff", "#7b2ff7", "#b040e0", "#ff00aa"]
                return colors[index]
            }
            anchors.bottom: parent.bottom

            Behavior on height {
                NumberAnimation {
                    duration: 80
                    easing.type: Easing.OutQuad
                }
            }
        }
    }
}
