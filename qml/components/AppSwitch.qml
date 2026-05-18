import QtQuick

Rectangle {
    id: control

    property var theme: null
    property bool checked: false

    signal toggled(bool checked)

    width: 52
    height: 32
    radius: height / 2
    color: checked ? (theme ? theme.accent : "#111111") : (theme ? theme.borderSubtle : "#E5E5EA")

    Rectangle {
        width: 28
        height: 28
        radius: 14
        x: control.checked ? control.width - width - 2 : 2
        y: 2
        color: theme ? theme.surface : "#FFFFFF"
        border.color: theme ? theme.borderStrong : "#D1D1D6"
        border.width: 1

        Behavior on x {
            NumberAnimation {
                duration: 140
                easing.type: Easing.OutCubic
            }
        }
    }

    Behavior on color {
        ColorAnimation {
            duration: 140
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            control.checked = !control.checked
            control.toggled(control.checked)
        }
    }
}
