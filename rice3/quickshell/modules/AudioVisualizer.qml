import QtQuick

Row {
    id: visualizer
    spacing: 2
    height: 18

    property var barHeights: [4, 8, 12, 8, 4]

    Timer {
        interval: 110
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
                var colors = ["#89b4fa", "#89dceb", "#cba6f7", "#f5c2e7", "#a6e3a1"]
                return colors[index]
            }
            anchors.bottom: parent.bottom

            Behavior on height {
                NumberAnimation {
                    duration: 90
                    easing.type: Easing.InOutSine
                }
            }
        }
    }
}
