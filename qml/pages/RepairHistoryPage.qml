import QtQuick
import QtQuick.Layouts

import "../components"

ColumnLayout {
    id: page

    property QtObject billStore
    property var theme: null
    property string selectedStatus: "全部"
    property int selectedIndex: -1
    property string searchText: ""
    property var statusFilters: ["全部", "已提交", "处理中", "已完成"]

    width: parent ? parent.width : 0
    spacing: 16

    function ticketVisible(status, category, ticketNo, content) {
        const keyword = searchText.trim()
        const statusMatched = selectedStatus === "全部" || selectedStatus === status
        const keywordMatched = keyword.length === 0
                || category.indexOf(keyword) >= 0
                || ticketNo.indexOf(keyword) >= 0
                || content.indexOf(keyword) >= 0
        return statusMatched && keywordMatched
    }

    Rectangle {
        Layout.fillWidth: true
        Layout.preferredHeight: 44
        radius: 16
        color: page.theme ? page.theme.surface : "#FFFFFF"
        border.color: page.theme ? page.theme.borderSubtle : "#E5E5EA"
        border.width: 1

        TextInput {
            id: repairSearch
            anchors.fill: parent
            anchors.leftMargin: 16
            anchors.rightMargin: 16
            verticalAlignment: TextInput.AlignVCenter
            text: page.searchText
            color: page.theme ? page.theme.textPrimary : "#0A0A0A"
            selectionColor: page.theme ? page.theme.accent : "#111111"
            selectedTextColor: page.theme ? page.theme.onAccent : "#FFFFFF"
            font.pixelSize: 14
            onTextChanged: page.searchText = text
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.leftMargin: 16
            text: "搜索报修记录"
            color: page.theme ? page.theme.textTertiary : "#A1A1A6"
            font.pixelSize: 14
            visible: repairSearch.text.length === 0
        }
    }

    AppCard {
        theme: page.theme
        Layout.fillWidth: true
        Layout.preferredHeight: 76

        Flow {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 10

            Repeater {
                model: page.statusFilters

                AppFilterChip {
                    theme: page.theme
                    text: modelData
                    selected: page.selectedStatus === modelData
                    onClicked: {
                        page.selectedStatus = modelData
                        page.selectedIndex = -1
                    }
                }
            }
        }
    }

    Repeater {
        model: page.billStore ? page.billStore.repairTickets : null

        AppCard {
            readonly property bool passesFilter: page.ticketVisible(model.status, model.category, model.ticketNo, model.content)

            theme: page.theme
            Layout.fillWidth: true
            Layout.preferredHeight: passesFilter ? 112 : 0
            height: passesFilter ? 112 : 0
            visible: passesFilter

            RowLayout {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 16

                Rectangle {
                    Layout.preferredWidth: 48
                    Layout.preferredHeight: 48
                    radius: 16
                    color: page.theme ? page.theme.controlFill : "#F2F2F7"

                    Text {
                        anchors.centerIn: parent
                        text: "修"
                        color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 18
                        font.bold: true
                    }
                }

                Column {
                    Layout.fillWidth: true
                    spacing: 7

                    Text {
                        width: parent.width
                        text: model.category + " · " + model.ticketNo
                        color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 16
                        font.bold: true
                        elide: Text.ElideRight
                    }

                    Text {
                        width: parent.width
                        text: model.content
                        color: page.theme ? page.theme.textSecondary : "#6E6E73"
                        font.pixelSize: 14
                        elide: Text.ElideRight
                    }

                    Text {
                        text: model.createdAt
                        color: page.theme ? page.theme.textTertiary : "#A1A1A6"
                        font.pixelSize: 12
                    }
                }

                Rectangle {
                    Layout.preferredWidth: 68
                    Layout.preferredHeight: 30
                    radius: 10
                    color: page.theme ? page.theme.statusFill : "#EFEFF4"
                    border.color: page.theme ? page.theme.borderStrong : "#C7C7CC"
                    border.width: 1

                    Text {
                        anchors.centerIn: parent
                        text: model.status
                        color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 13
                        font.bold: true
                    }
                }
            }

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: page.selectedIndex = index
            }
        }
    }

    AppCard {
        theme: page.theme
        Layout.fillWidth: true
        Layout.preferredHeight: page.selectedIndex >= 0 ? 190 : 0
        height: page.selectedIndex >= 0 ? 190 : 0
        visible: page.selectedIndex >= 0

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 24
            spacing: 12

            RowLayout {
                Layout.fillWidth: true

                Text {
                    text: page.selectedIndex >= 0 ? page.billStore.repairTickets.get(page.selectedIndex).category : ""
                    color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                    font.pixelSize: 20
                    font.bold: true
                }

                Item {
                    Layout.fillWidth: true
                }

                Text {
                    text: page.selectedIndex >= 0 ? page.billStore.repairTickets.get(page.selectedIndex).status : ""
                    color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                    font.pixelSize: 14
                    font.bold: true
                }
            }

            Text {
                text: page.selectedIndex >= 0 ? page.billStore.repairTickets.get(page.selectedIndex).ticketNo : ""
                color: page.theme ? page.theme.textSecondary : "#6E6E73"
                font.pixelSize: 13
            }

            Text {
                Layout.fillWidth: true
                text: page.selectedIndex >= 0 ? page.billStore.repairTickets.get(page.selectedIndex).content : ""
                color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                wrapMode: Text.WordWrap
                font.pixelSize: 15
                lineHeight: 1.3
            }

            Text {
                text: page.selectedIndex >= 0 ? "提交时间：" + page.billStore.repairTickets.get(page.selectedIndex).createdAt : ""
                color: page.theme ? page.theme.textTertiary : "#A1A1A6"
                font.pixelSize: 13
            }
        }
    }
}
