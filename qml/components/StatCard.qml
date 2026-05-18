import QtQuick
import QtQuick.Layouts

import "."

AppCard {
    id: card

    property string title: ""
    property string value: ""
    property string subtitle: ""

    Layout.fillWidth: true
    Layout.preferredHeight: 160

    Column {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 14

        Text {
            text: title
            color: card.theme ? card.theme.textSecondary : "#6E6E73"
            font.pixelSize: 15
        }

        Text {
            text: value
            color: card.theme ? card.theme.textPrimary : "#0A0A0A"
            font.pixelSize: 34
            font.bold: true
        }

        Rectangle {
            width: parent.width
            height: 1
            color: card.theme ? card.theme.borderSubtle : "#E5E5EA"
        }

        Text {
            width: parent.width
            text: subtitle
            color: card.theme ? card.theme.textSecondary : "#6E6E73"
            font.pixelSize: 14
            elide: Text.ElideRight
        }
    }
}
