import QtQuick
import QtQuick.Layouts

import "../components"

ColumnLayout {
    id: page

    property QtObject billStore
    property var theme: null

    width: parent ? parent.width : 0
    spacing: 24

    RowLayout {
        Layout.fillWidth: true
        spacing: 18

        StatCard {
            theme: page.theme
            title: "本月待缴"
            value: page.billStore ? page.billStore.pendingTotalText : "￥0.00"
            subtitle: "包含物业费、水费、电费、燃气费等"
        }

        StatCard {
            theme: page.theme
            title: "已缴账单"
            value: page.billStore ? page.billStore.paidCountText : "0 笔"
            subtitle: "近 12 个月缴费记录"
        }

        StatCard {
            theme: page.theme
            title: "房屋面积"
            value: page.billStore ? page.billStore.areaText : "--"
            subtitle: page.billStore ? page.billStore.building + page.billStore.room : ""
        }
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: 18

        UtilityTrendChart {
            theme: page.theme
            Layout.fillWidth: true
            trendModel: page.billStore ? page.billStore.utilityTrends : null
        }

        AppCard {
            theme: page.theme
            Layout.preferredWidth: 300
            Layout.preferredHeight: 400

            Column {
                anchors.fill: parent
                anchors.margins: 24
                spacing: 18

                Text {
                    text: "小区公告"
                    color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                    font.pixelSize: 22
                    font.bold: true
                }

                Repeater {
                    model: page.billStore ? page.billStore.announcements : null

                    Column {
                        width: parent.width
                        spacing: 16

                        Text {
                            width: parent.width
                            text: model.content
                            wrapMode: Text.WordWrap
                            color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                            font.pixelSize: 15
                            lineHeight: 1.3
                        }

                        Rectangle {
                            width: parent.width
                            height: index === page.billStore.announcements.count - 1 ? 0 : 1
                            color: page.theme ? page.theme.borderSubtle : "#E5E5EA"
                            visible: height > 0
                        }
                    }
                }
            }
        }
    }
}
