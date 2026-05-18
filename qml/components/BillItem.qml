import QtQuick
import QtQuick.Layouts

import "."

AppCard {
    id: bill

    property string name: ""
    property string month: ""
    property string amountText: ""
    property string usageText: ""
    property string status: "待缴"
    property string dueDate: ""
    property bool actionable: true

    signal payRequested()
    signal detailRequested()

    Layout.fillWidth: true
    Layout.preferredHeight: 86
    height: 86
    radius: 20
    clip: true

    RowLayout {
        anchors.fill: parent
        anchors.margins: 14
        spacing: 10

        Rectangle {
            Layout.preferredWidth: 40
            Layout.preferredHeight: 40
            radius: 14
            color: bill.theme ? bill.theme.controlFill : "#F2F2F7"

            Text {
                anchors.centerIn: parent
                text: bill.name.length > 0 ? bill.name[0] : "费"
                color: bill.theme ? bill.theme.textPrimary : "#0A0A0A"
                font.pixelSize: 18
                font.bold: true
            }
        }

        Column {
            Layout.fillWidth: true
            Layout.minimumWidth: 84
            spacing: 6

            Text {
                width: parent.width
                text: bill.name
                color: bill.theme ? bill.theme.textPrimary : "#0A0A0A"
                font.pixelSize: 16
                font.bold: true
                elide: Text.ElideRight
            }

            Text {
                width: parent.width
                text: bill.month + " · " + (bill.usageText.length > 0 ? bill.usageText + " · " : "") + "截止 " + bill.dueDate
                color: bill.theme ? bill.theme.textSecondary : "#6E6E73"
                font.pixelSize: 13
                elide: Text.ElideRight
            }
        }

        Text {
            Layout.preferredWidth: 86
            horizontalAlignment: Text.AlignRight
            text: bill.amountText
            color: bill.theme ? bill.theme.textPrimary : "#0A0A0A"
            font.pixelSize: 20
            font.bold: true
        }

        Rectangle {
            Layout.preferredWidth: 52
            Layout.preferredHeight: 30
            height: 30
            radius: 10
            color: bill.theme ? bill.theme.statusFill : (bill.status === "已缴" ? "#F2F2F7" : "#EFEFF4")
            border.color: bill.theme ? bill.theme.borderStrong : (bill.status === "已缴" ? "#D1D1D6" : "#C7C7CC")
            border.width: 1

            Text {
                anchors.centerIn: parent
                text: bill.status
                color: bill.theme ? bill.theme.textPrimary : "#0A0A0A"
                font.pixelSize: 13
                font.bold: true
            }
        }

        AppButton {
            visible: bill.actionable
            theme: bill.theme
            text: bill.status === "已缴" ? "详情" : "缴费"
            primary: bill.status !== "已缴"
            onClicked: {
                if (bill.status === "已缴") {
                    bill.detailRequested()
                } else {
                    bill.payRequested()
                }
            }
        }
    }
}
