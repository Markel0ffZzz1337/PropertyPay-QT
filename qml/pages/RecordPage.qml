import QtQuick
import QtQuick.Layouts

import "../components"

Item {
    id: page

    property QtObject billStore
    property var theme: null
    property string selectedMonth: "全部"
    property string selectedType: "全部"
    property bool monthPickerOpen: false
    property bool detailOpen: false
    property var detailRecord: ({})
    property int pickerYear: 2026
    property var monthFilters: ["01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11", "12"]
    property var typeFilters: ["全部", "物业费", "水费", "电费", "燃气费", "停车费"]

    width: parent ? parent.width : 0
    height: 620

    function recordVisible(name, monthKey) {
        return (selectedMonth === "全部" || selectedMonth === monthKey)
                && (selectedType === "全部" || selectedType === name)
    }

    function openDetail(index) {
        if (!page.billStore) {
            return
        }

        page.detailRecord = page.billStore.paidBillDetail(index)
        page.detailOpen = true
        page.monthPickerOpen = false
    }

    function detailValue(key, fallback) {
        if (!page.detailRecord || page.detailRecord[key] === undefined || page.detailRecord[key] === "") {
            return fallback
        }
        return page.detailRecord[key]
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 16

        AppCard {
            theme: page.theme
            Layout.fillWidth: true
            Layout.preferredHeight: 132

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 14

                RowLayout {
                    Layout.fillWidth: true

                    AppFilterChip {
                        theme: page.theme
                        text: "全部"
                        selected: page.selectedMonth === "全部"
                        onClicked: {
                            page.selectedMonth = "全部"
                            page.monthPickerOpen = false
                        }
                    }

                    AppFilterChip {
                        theme: page.theme
                        text: page.selectedMonth === "全部" ? "选择时间" : page.selectedMonth
                        selected: page.monthPickerOpen || page.selectedMonth !== "全部"
                        onClicked: page.monthPickerOpen = true
                    }

                    Item {
                        Layout.fillWidth: true
                    }
                }

                Flow {
                    Layout.fillWidth: true
                    spacing: 10

                    Repeater {
                        model: page.typeFilters

                        AppFilterChip {
                            theme: page.theme
                            text: modelData
                            selected: page.selectedType === modelData
                            onClicked: page.selectedType = modelData
                        }
                    }
                }
            }
        }

        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 16
            clip: true
            model: page.billStore ? page.billStore.paidBills : null

            delegate: BillItem {
                readonly property bool passesFilter: page.recordVisible(model.name, model.monthKey)

                width: ListView.view.width
                theme: page.theme
                height: passesFilter ? 86 : 0
                visible: passesFilter
                name: model.name
                month: model.month
                amountText: model.amountText
                usageText: model.usageText
                dueDate: model.dueDate
                status: model.status
                onDetailRequested: page.openDetail(index)
            }
        }
    }

    Item {
        id: pickerOverlay

        anchors.fill: parent
        visible: page.monthPickerOpen
        z: 100

        Rectangle {
            anchors.fill: parent
            color: page.theme && page.theme.darkMode ? "#99000000" : "#80FFFFFF"
        }

        MouseArea {
            anchors.fill: parent
            onClicked: page.monthPickerOpen = false
        }

        Rectangle {
            width: Math.min(parent.width - 80, 540)
            height: 306
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 76
            radius: 24
            color: page.theme && page.theme.darkMode ? "#E61C1C1E" : "#EEFFFFFF"
            border.color: page.theme ? page.theme.borderSubtle : "#E5E5EA"
            border.width: 1

            MouseArea {
                anchors.fill: parent
            }

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 22
                spacing: 18

                RowLayout {
                    Layout.fillWidth: true

                    Rectangle {
                        Layout.preferredWidth: 38
                        Layout.preferredHeight: 34
                        radius: 13
                        color: page.theme ? page.theme.controlFill : "#F2F2F7"

                        Text {
                            anchors.centerIn: parent
                            text: "‹"
                            color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                            font.pixelSize: 24
                            font.bold: true
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: page.pickerYear -= 1
                        }
                    }

                    Item {
                        Layout.fillWidth: true
                    }

                    Text {
                        text: page.pickerYear + "年"
                        color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 22
                        font.bold: true
                    }

                    Item {
                        Layout.fillWidth: true
                    }

                    Rectangle {
                        Layout.preferredWidth: 38
                        Layout.preferredHeight: 34
                        radius: 13
                        color: page.theme ? page.theme.controlFill : "#F2F2F7"

                        Text {
                            anchors.centerIn: parent
                            text: "›"
                            color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                            font.pixelSize: 24
                            font.bold: true
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: page.pickerYear += 1
                        }
                    }
                }

                GridLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    columns: 4
                    rowSpacing: 12
                    columnSpacing: 12

                    Repeater {
                        model: page.monthFilters

                        AppFilterChip {
                            Layout.fillWidth: true
                            theme: page.theme
                            text: modelData + "月"
                            selected: page.selectedMonth === page.pickerYear + "-" + modelData
                            onClicked: {
                                page.selectedMonth = page.pickerYear + "-" + modelData
                                page.monthPickerOpen = false
                            }
                        }
                    }
                }
            }
        }
    }

    Item {
        id: detailOverlay

        anchors.fill: parent
        visible: page.detailOpen
        z: 120

        Rectangle {
            anchors.fill: parent
            color: page.theme && page.theme.darkMode ? "#A6000000" : "#8CFFFFFF"
        }

        MouseArea {
            anchors.fill: parent
            onClicked: page.detailOpen = false
        }

        Rectangle {
            width: Math.min(parent.width - 80, 520)
            height: 420
            anchors.centerIn: parent
            radius: 24
            color: page.theme && page.theme.darkMode ? "#F21C1C1E" : "#F7FFFFFF"
            border.color: page.theme ? page.theme.borderSubtle : "#E5E5EA"
            border.width: 1

            MouseArea {
                anchors.fill: parent
            }

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 24
                spacing: 18

                RowLayout {
                    Layout.fillWidth: true

                    Column {
                        Layout.fillWidth: true
                        spacing: 6

                        Text {
                            width: parent.width
                            text: page.detailValue("name", "缴费详情")
                            color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                            font.pixelSize: 24
                            font.bold: true
                            elide: Text.ElideRight
                        }

                        Text {
                            width: parent.width
                            text: page.detailValue("month", "--") + " · " + page.detailValue("status", "已缴")
                            color: page.theme ? page.theme.textSecondary : "#6E6E73"
                            font.pixelSize: 14
                            elide: Text.ElideRight
                        }
                    }

                    Rectangle {
                        Layout.preferredWidth: 36
                        Layout.preferredHeight: 36
                        radius: 13
                        color: page.theme ? page.theme.controlFill : "#F2F2F7"

                        Text {
                            anchors.centerIn: parent
                            text: "×"
                            color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                            font.pixelSize: 20
                            font.bold: true
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: page.detailOpen = false
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 1
                    color: page.theme ? page.theme.borderSubtle : "#E5E5EA"
                }

                GridLayout {
                    Layout.fillWidth: true
                    columns: 2
                    rowSpacing: 14
                    columnSpacing: 18

                    Text {
                        text: "缴费金额"
                        color: page.theme ? page.theme.textSecondary : "#6E6E73"
                        font.pixelSize: 14
                    }

                    Text {
                        Layout.fillWidth: true
                        text: page.detailValue("amountText", "￥0.00")
                        color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 18
                        font.bold: true
                        horizontalAlignment: Text.AlignRight
                    }

                    Text {
                        text: "用量 / 车位"
                        color: page.theme ? page.theme.textSecondary : "#6E6E73"
                        font.pixelSize: 14
                    }

                    Text {
                        Layout.fillWidth: true
                        text: page.detailValue("usageText", "无")
                        color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 14
                        horizontalAlignment: Text.AlignRight
                        elide: Text.ElideRight
                    }

                    Text {
                        text: "支付时间"
                        color: page.theme ? page.theme.textSecondary : "#6E6E73"
                        font.pixelSize: 14
                    }

                    Text {
                        Layout.fillWidth: true
                        text: page.detailValue("paymentTime", "--")
                        color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 14
                        horizontalAlignment: Text.AlignRight
                        elide: Text.ElideRight
                    }

                    Text {
                        text: "支付方式"
                        color: page.theme ? page.theme.textSecondary : "#6E6E73"
                        font.pixelSize: 14
                    }

                    Text {
                        Layout.fillWidth: true
                        text: page.detailValue("paymentMethod", "--")
                        color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 14
                        horizontalAlignment: Text.AlignRight
                        elide: Text.ElideRight
                    }

                    Text {
                        text: "房屋"
                        color: page.theme ? page.theme.textSecondary : "#6E6E73"
                        font.pixelSize: 14
                    }

                    Text {
                        Layout.fillWidth: true
                        text: page.detailValue("houseText", "--")
                        color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 14
                        horizontalAlignment: Text.AlignRight
                        elide: Text.ElideRight
                    }

                    Text {
                        text: "服务方"
                        color: page.theme ? page.theme.textSecondary : "#6E6E73"
                        font.pixelSize: 14
                    }

                    Text {
                        Layout.fillWidth: true
                        text: page.detailValue("serviceProvider", "--")
                        color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 14
                        horizontalAlignment: Text.AlignRight
                        elide: Text.ElideRight
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 48
                    radius: 16
                    color: page.theme ? page.theme.controlFill : "#F2F2F7"

                    Text {
                        anchors.centerIn: parent
                        width: parent.width - 28
                        text: page.detailValue("orderNo", "--")
                        color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 13
                        horizontalAlignment: Text.AlignHCenter
                        elide: Text.ElideMiddle
                    }
                }
            }
        }
    }
}
