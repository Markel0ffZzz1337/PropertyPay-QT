import QtQuick
import QtQuick.Layouts

import "../components"

ColumnLayout {
    id: page

    property QtObject billStore
    property var theme: null

    width: parent ? parent.width : 0
    spacing: 16

    ColumnLayout {
        Layout.fillWidth: true
        spacing: 14

        Text {
            text: "本月水电气用量"
            color: page.theme ? page.theme.textPrimary : "#0A0A0A"
            font.pixelSize: 20
            font.bold: true
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 14

            Repeater {
                model: page.billStore ? page.billStore.utilityUsages : null

                UsageCard {
                    theme: page.theme
                    title: model.name
                    value: model.value
                    unit: model.unit
                    period: model.period
                    trend: model.trend
                    Layout.preferredHeight: 108
                }
            }
        }
    }

    ListView {
        Layout.fillWidth: true
        Layout.preferredHeight: 460
        spacing: 16
        clip: true
        model: page.billStore ? page.billStore.pendingBills : null

        delegate: BillItem {
            width: ListView.view.width
            theme: page.theme
            name: model.name
            month: model.month
            amountText: model.amountText
            usageText: model.usageText
            dueDate: model.dueDate
            status: model.status
            onPayRequested: page.billStore.payPendingBill(index)
        }
    }
}
