import QtQuick
import QtQuick.Layouts

import "../components"

ColumnLayout {
    id: page

    property QtObject billStore
    property var theme: null
    property string selectedCategory: "水管漏水"
    property var categories: ["水管漏水", "门禁故障", "公共照明", "电梯问题", "墙面地面", "其他"]

    width: parent ? parent.width : 0
    spacing: 18

    ListModel {
        id: attachmentModel
    }

    AppCard {
        theme: page.theme
        Layout.fillWidth: true
        Layout.preferredHeight: 430

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 28
            spacing: 20

            Text {
                text: "提交报修"
                color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                font.pixelSize: 24
                font.bold: true
            }

            Flow {
                Layout.fillWidth: true
                spacing: 10

                Repeater {
                    model: page.categories

                    AppFilterChip {
                        theme: page.theme
                        text: modelData
                        selected: page.selectedCategory === modelData
                        onClicked: page.selectedCategory = modelData
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 104
                radius: 18
                color: page.theme ? page.theme.controlFill : "#F2F2F7"
                border.color: page.theme ? page.theme.borderSubtle : "#E5E5EA"
                border.width: 1

                TextEdit {
                    id: descriptionInput
                    anchors.fill: parent
                    anchors.margins: 16
                    color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                    selectedTextColor: page.theme ? page.theme.onAccent : "#FFFFFF"
                    selectionColor: page.theme ? page.theme.accent : "#111111"
                    wrapMode: TextEdit.WordWrap
                    font.pixelSize: 15
                }

                Text {
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.leftMargin: 16
                    anchors.topMargin: 16
                    text: "描述故障位置和现象"
                    color: page.theme ? page.theme.textTertiary : "#A1A1A6"
                    font.pixelSize: 15
                    visible: descriptionInput.text.length === 0
                }
            }

            RowLayout {
                Layout.fillWidth: true

                Text {
                    text: "现场图片"
                    color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                    font.pixelSize: 16
                    font.bold: true
                }

                Item {
                    Layout.fillWidth: true
                }

                AppButton {
                    theme: page.theme
                    text: "上传图片"
                    primary: false
                    onClicked: {
                        attachmentModel.append({
                            "name": "图片 " + (attachmentModel.count + 1)
                        })
                    }
                }
            }

            Flow {
                Layout.fillWidth: true
                spacing: 10

                Repeater {
                    model: attachmentModel

                    Rectangle {
                        width: 84
                        height: 58
                        radius: 14
                        color: page.theme ? page.theme.controlFill : "#F2F2F7"
                        border.color: page.theme ? page.theme.borderSubtle : "#E5E5EA"
                        border.width: 1

                        Text {
                            anchors.centerIn: parent
                            text: model.name
                            color: page.theme ? page.theme.textSecondary : "#6E6E73"
                            font.pixelSize: 13
                        }
                    }
                }

                Text {
                    text: attachmentModel.count === 0 ? "未选择图片" : ""
                    color: page.theme ? page.theme.textTertiary : "#A1A1A6"
                    font.pixelSize: 13
                    visible: attachmentModel.count === 0
                }
            }

            RowLayout {
                Layout.fillWidth: true

                Text {
                    text: "物业将在 24 小时内联系确认"
                    color: page.theme ? page.theme.textSecondary : "#6E6E73"
                    font.pixelSize: 14
                }

                Item {
                    Layout.fillWidth: true
                }

                AppButton {
                    theme: page.theme
                    text: "提交"
                    onClicked: {
                        if (page.billStore) {
                            page.billStore.submitRepair(page.selectedCategory, descriptionInput.text)
                            descriptionInput.text = ""
                            attachmentModel.clear()
                        }
                    }
                }
            }
        }
    }

    AppCard {
        theme: page.theme
        Layout.fillWidth: true
        Layout.preferredHeight: 120

        RowLayout {
            anchors.fill: parent
            anchors.margins: 24
            spacing: 16

            Column {
                Layout.fillWidth: true
                spacing: 8

                Text {
                    text: "最近报修"
                    color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                    font.pixelSize: 18
                    font.bold: true
                }

                Text {
                    text: page.billStore && page.billStore.repairTickets.count > 0 ? page.billStore.repairTickets.get(0).content : "暂无报修记录"
                    color: page.theme ? page.theme.textSecondary : "#6E6E73"
                    font.pixelSize: 14
                    elide: Text.ElideRight
                    width: parent.width
                }
            }

            Text {
                text: page.billStore && page.billStore.repairTickets.count > 0 ? page.billStore.repairTickets.get(0).status : "--"
                color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                font.pixelSize: 15
                font.bold: true
            }
        }
    }
}
