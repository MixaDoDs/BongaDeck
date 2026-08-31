import QtQuick
import QtQuick.Window

Window {
    id: root
    objectName: "bongaDeck"
    visible: false
    width: overlayWidth
    height: overlayHeight
    color: "transparent"
    flags: Qt.FramelessWindowHint | Qt.WindowDoesNotAcceptFocus
        | Qt.WindowTransparentForInput
    title: "BongaDeck"

    property bool leftDown: false
    property bool rightDown: false
    property int keypressDuration: 95
    readonly property string frameFile: {
        if (root.leftDown && root.rightDown)
            return "bongo-cat-both-down.png"
        if (root.leftDown)
            return "bongo-cat-left-down.png"
        if (root.rightDown)
            return "bongo-cat-right-down.png"
        return "bongo-cat-both-up.png"
    }

    function triggerLeft() {
        leftDown = true
        leftTimer.restart()
    }
    function triggerRight() {
        rightDown = true
        rightTimer.restart()
    }

    Connections {
        target: inputBridge
        function onLeftTriggered() { root.triggerLeft() }
        function onRightTriggered() { root.triggerRight() }
    }

    Timer { id: leftTimer; interval: root.keypressDuration; onTriggered: root.leftDown = false }
    Timer { id: rightTimer; interval: root.keypressDuration; onTriggered: root.rightDown = false }

    Image {
        id: frame
        anchors.fill: parent
        fillMode: Image.Stretch
        smooth: true
        mipmap: true
        source: Qt.resolvedUrl("assets/" + root.frameFile)
    }
}
