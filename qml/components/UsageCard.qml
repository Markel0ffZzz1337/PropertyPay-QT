import QtQuick
import QtQuick.Layouts

import "."

AppCard {
    id: card

    property string title: ""
    property string value: ""
    property string unit: ""
    property string period: ""
    property string trend: ""

    Layout.fillWidth: true
    Layout.preferredHeight: 118

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 6

        RowLayout {
            Layout.fillWidth: true

            Text {
                text: card.title
                color: card.theme ? card.theme.textSecondary : "#6E6E73"
                font.pixelSize: 15
            }

            Item {
                Layout.fillWidth: true
            }

            Text {
                text: card.period
                color: card.theme ? card.theme.textTertiary : "#A1A1A6"
                font.pixelSize: 12
                elide: Text.ElideRight
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 5

            Text {
                text: card.value
                color: card.theme ? card.theme.textPrimary : "#0A0A0A"
                font.pixelSize: 26
                font.bold: true
            }

            Text {
                Layout.alignment: Qt.AlignBottom
                text: card.unit
                color: card.theme ? card.theme.textSecondary : "#6E6E73"
                font.pixelSize: 14
            }

            Item {
                Layout.fillWidth: true
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 1
            color: card.theme ? card.theme.borderSubtle : "#E5E5EA"
        }

        Text {
            Layout.fillWidth: true
            text: card.trend
            color: card.theme ? card.theme.textSecondary : "#6E6E73"
            font.pixelSize: 12
            elide: Text.ElideRight
        }
    }
}
