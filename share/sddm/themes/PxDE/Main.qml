import QtQuick 2.15
import SddmComponents 2.0

Rectangle {
    id: root
    width: 1280; height: 720
    color: "#0b0720"
    readonly property string fontPx: "Pixelify Sans"
    readonly property string fontSc: "Silkscreen"

    Image { anchors.fill: parent; source: "background.png"; fillMode: Image.PreserveAspectCrop; smooth: false }
    Rectangle { anchors.fill: parent; color: "#0b0720"; opacity: 0.35 }

    Rectangle {
        id: card
        width: 420; height: 440
        anchors.centerIn: parent
        color: "#120a2e"; opacity: 0.96
        border.width: 4; border.color: "#9b4dff"

        Image { id: logo; source: "logo.png"; smooth: false; width: 120; height: 120
                anchors { top: parent.top; topMargin: 24; horizontalCenter: parent.horizontalCenter } }

        Column {
            anchors { top: logo.bottom; topMargin: 20; horizontalCenter: parent.horizontalCenter }
            spacing: 14
            Rectangle {
                width: 320; height: 44; color: "#0b0720"; border.width: 2; border.color: userInput.activeFocus ? "#4cc9ff" : "#4a2fa0"
                TextInput { id: userInput; anchors { fill: parent; margins: 10 } text: userModel.lastUser
                            color: "#ece4ff"; font.family: root.fontPx; font.pixelSize: 18; selectByMouse: true
                            KeyNavigation.tab: passInput; Keys.onReturnPressed: passInput.forceActiveFocus() }
            }
            Rectangle {
                width: 320; height: 44; color: "#0b0720"; border.width: 2; border.color: passInput.activeFocus ? "#4cc9ff" : "#4a2fa0"
                TextInput { id: passInput; anchors { fill: parent; margins: 10 } echoMode: TextInput.Password; passwordCharacter: "\u25A0"
                            color: "#ece4ff"; font.family: root.fontPx; font.pixelSize: 18; focus: true
                            Keys.onReturnPressed: sddm.login(userInput.text, passInput.text, sessionModel.lastIndex) }
            }
            Rectangle {
                width: 320; height: 44; color: loginArea.pressed ? "#d63cff" : "#9b4dff"; border.width: 2; border.color: "#d63cff"
                Text { anchors.centerIn: parent; text: "LOG IN"; color: "#0b0720"; font.family: root.fontSc; font.pixelSize: 18 }
                MouseArea { id: loginArea; anchors.fill: parent
                            onClicked: sddm.login(userInput.text, passInput.text, sessionModel.lastIndex) }
            }
            Text { id: msg; width: 320; horizontalAlignment: Text.AlignHCenter; text: ""; color: "#ff4f8b"
                   font.family: root.fontPx; font.pixelSize: 14 }
        }
    }

    Row {
        anchors { right: parent.right; bottom: parent.bottom; margins: 24 }
        spacing: 12
        Repeater {
            model: [ { t: "REBOOT", c: "#4cc9ff", a: 0 }, { t: "POWER OFF", c: "#ff4f8b", a: 1 } ]
            Rectangle {
                width: 120; height: 36; color: "#120a2e"; border.width: 2; border.color: modelData.c
                Text { anchors.centerIn: parent; text: modelData.t; color: modelData.c; font.family: root.fontSc; font.pixelSize: 12 }
                MouseArea { anchors.fill: parent; onClicked: modelData.a === 0 ? sddm.reboot() : sddm.powerOff() }
            }
        }
    }
    Text { anchors { left: parent.left; bottom: parent.bottom; margins: 24 } text: "LEGENDARYOS  //  PXDE"
           color: "#6c5fa0"; font.family: root.fontSc; font.pixelSize: 12 }

    Connections {
        target: sddm
        function onLoginFailed() { msg.text = "Niepoprawne haslo"; passInput.text = ""; passInput.forceActiveFocus() }
    }
    Component.onCompleted: passInput.forceActiveFocus()
}
