import QtQuick
import QtQuick.Layouts

import "../components"

AppCard {
    id: page

    width: parent ? parent.width : 0
    height: 320

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 28
        spacing: 18

        Text {
            text: "设置"
            color: page.theme ? page.theme.textPrimary : "#0A0A0A"
            font.pixelSize: 24
            font.bold: true
        }

        SettingRow {
            title: "当前版本"
            value: "V1 本地模拟版"
        }

        SettingRow {
            title: "数据模式"
            value: "Mock Store"
        }

        RowLayout {
            Layout.fillWidth: true

            Column {
                spacing: 4

                Text {
                    text: "界面主题"
                    color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                    font.pixelSize: 16
                    font.bold: true
                }

                Text {
                    text: page.theme && page.theme.darkMode ? "深色模式" : "浅色模式"
                    color: page.theme ? page.theme.textSecondary : "#6E6E73"
                    font.pixelSize: 13
                }
            }

            Item {
                Layout.fillWidth: true
            }

            AppSwitch {
                theme: page.theme
                checked: page.theme ? page.theme.darkMode : false
                onToggled: function(checked) {
                    if (page.theme) {
                        page.theme.darkMode = checked
                    }
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true

            Column {
                spacing: 4

                Text {
                    text: "自动提醒"
                    color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                    font.pixelSize: 16
                    font.bold: true
                }

                Text {
                    text: "到期前提醒待缴账单"
                    color: page.theme ? page.theme.textSecondary : "#6E6E73"
                    font.pixelSize: 13
                }
            }

            Item {
                Layout.fillWidth: true
            }

            AppSwitch {
                theme: page.theme
                checked: true
            }
        }
    }

    component SettingRow: RowLayout {
        property string title: ""
        property string value: ""

        Layout.fillWidth: true

        Text {
            text: title
            color: page.theme ? page.theme.textPrimary : "#0A0A0A"
            font.pixelSize: 16
        }

        Item {
            Layout.fillWidth: true
        }

        Text {
            text: value
            color: page.theme ? page.theme.textSecondary : "#6E6E73"
            font.pixelSize: 15
        }
    }
}
