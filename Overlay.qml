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
    property bool mouseClicked: false
    property int keypressDuration: 95
    readonly property bool mouseMode: overlayUsesMouse
    readonly property string frameFile: {
        if (root.mouseMode)
            return root.leftDown ? "bongo-cat-left-down.png" : "bongo-cat-both-up.png"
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
        if (root.mouseMode) {
            triggerLeft()
            return
        }
        rightDown = true
        rightTimer.restart()
    }

    Connections {
        target: inputBridge
        function onLeftTriggered() { root.triggerLeft() }
        function onRightTriggered() { root.triggerRight() }
        function onMouseButton(button) {
            if (!root.mouseMode)
                return
            root.mouseClicked = true
            clickTimer.restart()
        }
    }

    Timer { id: leftTimer; interval: root.keypressDuration; onTriggered: root.leftDown = false }
    Timer { id: rightTimer; interval: root.keypressDuration; onTriggered: root.rightDown = false }
    Timer { id: clickTimer; interval: 90; onTriggered: root.mouseClicked = false }

    Image {
        id: frame
        anchors.fill: parent
        fillMode: Image.Stretch
        smooth: true
        mipmap: true
        source: Qt.resolvedUrl("assets/" + root.frameFile)
    }

    Image {
        id: mouseSprite
        visible: root.mouseMode
        width: root.width * 0.095
        height: width * 1.2
        x: root.width * 0.70 - width / 2 + (inputBridge.cursorNX - 0.5) * root.width * 0.28
        y: root.height * 0.64 - height / 2 + (inputBridge.cursorNY - 0.5) * root.height * 0.22
            + (root.mouseClicked ? root.height * 0.02 : 0)
        rotation: (inputBridge.cursorNX - 0.5) * 18
        source: Qt.resolvedUrl("assets/mouse.png")
        fillMode: Image.PreserveAspectFit
        smooth: true
        mipmap: true
        Behavior on x { NumberAnimation { duration: 40; easing.type: Easing.OutCubic } }
        Behavior on y { NumberAnimation { duration: 40; easing.type: Easing.OutCubic } }
    }
}
