import QtQuick

Row {
    id: visualizer
    spacing: 2
    height: 20

    property var barHeights: [5, 10, 14, 10, 5]

    Timer {
        interval: 120
        running: true
        repeat: true
        onTriggered: {
            var newHeights = []
            for (var i = 0; i < 5; i++) {
                newHeights.push(3 + Math.random() * 15)
            }
            visualizer.barHeights = newHeights
        }
    }

    Repeater {
        model: 5

        Rectangle {
            width: 3
            height: visualizer.barHeights[index] || 5
            radius: 1.5
            color: {
                var colors = ["#6aab9a", "#8fbc5a", "#b0c94a", "#d4a053", "#c76b4a"]
                return colors[index]
            }
            anchors.bottom: parent.bottom

            Behavior on height {
                NumberAnimation {
                    duration: 100
                    easing.type: Easing.InOutSine
                }
            }
        }
    }
}
