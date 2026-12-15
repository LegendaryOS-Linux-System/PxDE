import QtQuick

Rectangle {
    id: root
    color: "#0b0720"
    property int stage

    Image {
        id: logo
        source: "images/logo.png"
        smooth: false
        width: 240; height: 240
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        anchors.verticalCenterOffset: -40
        opacity: 0
        NumberAnimation on opacity { to: 1; duration: 700; running: true }
        SequentialAnimation on anchors.verticalCenterOffset {
            loops: Animation.Infinite
            NumberAnimation { to: -48; duration: 1400; easing.type: Easing.InOutQuad }
            NumberAnimation { to: -40; duration: 1400; easing.type: Easing.InOutQuad }
        }
    }

    // pasek ladowania z kwadratow, 8 pol - wypelnia sie wraz z `stage`
    Row {
        spacing: 8
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: logo.bottom
        anchors.topMargin: 56
        Repeater {
            model: 8
            Rectangle {
                width: 16; height: 16
                color: index < root.stage + 2 ? "#9b4dff" : "#241658"
                border.width: 2
                border.color: index < root.stage + 2 ? "#d63cff" : "#33207a"
                Behavior on color { ColorAnimation { duration: 180 } }
            }
        }
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 36
        text: "LEGENDARYOS  //  PXDE"
        color: "#6c5fa0"
        font.family: "Silkscreen"
        font.pixelSize: 14
    }
}
