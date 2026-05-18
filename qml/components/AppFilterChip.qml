import QtQuick

Rectangle {
    id: chip

    property var theme: null
    property string text: ""
    property bool selected: false
    property real pressOffset: selected ? 2 : 0

    signal clicked()

    width: chipText.implicitWidth + 28
    height: 36
    transform: Translate {
        y: chip.pressOffset
    }
    radius: 14
    color: selected ? (theme ? theme.selectedFill : "#E8E8ED") : (theme ? theme.controlFill : "#F2F2F7")
    border.color: theme ? theme.borderSubtle : "#E5E5EA"
    border.width: 1

    Text {
        id: chipText
        anchors.centerIn: parent
        text: chip.text
        color: chip.theme ? chip.theme.textPrimary : "#0A0A0A"
        font.pixelSize: 14
        font.bold: chip.selected
        font.weight: chip.selected ? Font.Bold : Font.Normal
    }

    Behavior on pressOffset {
        NumberAnimation {
            duration: 120
            easing.type: Easing.OutCubic
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: chip.clicked()
    }
}
