import QtQuick
import QtQuick.Layouts

Rectangle {
    id: button

    property var theme: null
    property string text: "按钮"
    property bool primary: true

    signal clicked()

    Layout.preferredWidth: primary ? 72 : 88
    Layout.preferredHeight: 38
    width: primary ? 72 : 88
    height: 38
    radius: 14
    color: {
        if (!enabled) return button.theme ? button.theme.disabledFill : "#D1D1D6"
        if (!primary) return mouseArea.pressed ? (button.theme ? button.theme.selectedFill : "#E5E5EA") : (button.theme ? button.theme.controlFill : "#F2F2F7")
        return mouseArea.pressed ? (button.theme ? button.theme.accentPressed : "#2C2C2E") : (button.theme ? button.theme.accent : "#111111")
    }
    border.color: primary ? "transparent" : (theme ? theme.borderSubtle : "#E5E5EA")
    border.width: primary ? 0 : 1
    opacity: enabled ? 1 : 0.7

    Text {
        anchors.centerIn: parent
        text: button.text
        color: {
            if (!button.primary) return button.theme ? button.theme.textPrimary : "#111111"
            if (!button.theme) return "#FFFFFF"
            return button.theme.darkMode ? "#111214" : "#FFFFFF"
        }
        font.pixelSize: 14
        font.bold: true
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        enabled: button.enabled
        cursorShape: Qt.PointingHandCursor
        onClicked: button.clicked()
    }
}
