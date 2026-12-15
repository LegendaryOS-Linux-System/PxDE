import QtQuick
import QtQuick.Layouts
import org.kde.plasma.core as PlasmaCore
import org.kde.kwin as KWin

// PxDE - przelacznik okien (Alt+Tab): siatka kafli z zywymi miniaturami, schodkowe rogi, cyan/magenta zaznaczenie.
KWin.TabBoxSwitcher {
    id: tabBox
    currentIndex: grid.currentIndex

    readonly property color cBg:     "#0b0720"
    readonly property color cTile:   "#1a1040"
    readonly property color cLine:   "#4a2fa0"
    readonly property color cSel:    "#4cc9ff"
    readonly property color cSelAlt: "#d63cff"
    readonly property color cText:   "#ece4ff"

    PlasmaCore.Dialog {
        id: dialog
        location: PlasmaCore.Types.Floating
        visible: tabBox.visible
        flags: Qt.X11BypassWindowManagerHint
        x: tabBox.screenGeometry.x + (tabBox.screenGeometry.width - width) / 2
        y: tabBox.screenGeometry.y + (tabBox.screenGeometry.height - height) / 2

        mainItem: Rectangle {
            id: frame
            color: tabBox.cBg
            border.width: 4
            border.color: "#9b4dff"
            readonly property int cols: Math.max(1, Math.min(grid.count, 4))
            readonly property int rows: Math.max(1, Math.ceil(grid.count / cols))
            width:  cols * 256 + 32
            height: rows * 196 + 32 + 28

            // wyciete rogi (efekt pixel-notch)
            Repeater {
                model: [[0,0],[1,0],[0,1],[1,1]]
                Rectangle {
                    width: 8; height: 8; color: "#0b0720"
                    x: modelData[0] ? frame.width - 8 : 0
                    y: modelData[1] ? frame.height - 8 : 0
                    z: 5
                }
            }

            GridView {
                id: grid
                anchors { fill: parent; margins: 16; bottomMargin: 44 }
                cellWidth: 256; cellHeight: 196
                model: tabBox.model
                interactive: false
                currentIndex: tabBox.currentIndex
                onCurrentIndexChanged: tabBox.currentIndex = currentIndex
                highlightMoveDuration: 0

                delegate: Item {
                    id: tile
                    width: grid.cellWidth; height: grid.cellHeight
                    readonly property bool selected: GridView.isCurrentItem

                    Rectangle {
                        anchors { fill: parent; margins: 6 }
                        color: tile.selected ? "#241658" : tabBox.cTile
                        border.width: tile.selected ? 4 : 2
                        border.color: tile.selected ? tabBox.cSel : tabBox.cLine
                        Behavior on border.color { ColorAnimation { duration: 90 } }

                        KWin.WindowThumbnail {
                            wId: model.windowId
                            anchors { fill: parent; margins: 8; bottomMargin: 34 }
                        }
                        Image {
                            source: "image://icon/" + model.icon
                            smooth: false
                            width: 24; height: 24
                            anchors { left: parent.left; bottom: parent.bottom; margins: 6 }
                        }
                        Text {
                            anchors { left: parent.left; right: parent.right; bottom: parent.bottom; leftMargin: 38; rightMargin: 8; bottomMargin: 10 }
                            text: model.caption
                            elide: Text.ElideRight
                            color: tile.selected ? tabBox.cSel : tabBox.cText
                            font.family: "Pixelify Sans"
                            font.pixelSize: 14
                        }
                        // znacznik zaznaczenia - kwadracik w rogu
                        Rectangle {
                            visible: tile.selected
                            width: 10; height: 10; color: tabBox.cSelAlt
                            anchors { right: parent.right; top: parent.top; margins: -5 }
                        }
                    }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: { grid.currentIndex = index; grid.model.activate(index) }
                    }
                }
            }

            Text {
                anchors { horizontalCenter: parent.horizontalCenter; bottom: parent.bottom; bottomMargin: 14 }
                text: grid.currentItem ? String(tabBox.model.data(tabBox.model.index(grid.currentIndex, 0), Qt.DisplayRole)).toUpperCase() : ""
                color: "#a99fd0"
                font.family: "Silkscreen"
                font.pixelSize: 14
                elide: Text.ElideRight
                width: parent.width - 40
                horizontalAlignment: Text.AlignHCenter
            }
        }
    }
}
