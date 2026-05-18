import QtQuick
import QtQuick.Layouts

Rectangle {
    id: sidebar

    property var theme: null
    property int currentPage: 0

    signal pageSelected(int page)

    color: theme ? theme.surface : "#FFFFFF"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 24

        RowLayout {
            spacing: 12

            Rectangle {
                width: 42
                height: 42
                radius: 14
                color: sidebar.theme ? sidebar.theme.accent : "#111111"

                Text {
                    anchors.centerIn: parent
                    text: "P"
                    color: sidebar.theme ? sidebar.theme.onAccent : "#FFFFFF"
                    font.pixelSize: 22
                    font.bold: true
                }
            }

            Column {
                spacing: 2

                Text {
                    text: "PropertyPay"
                    color: sidebar.theme ? sidebar.theme.textPrimary : "#0A0A0A"
                    font.pixelSize: 18
                    font.bold: true
                }

                Text {
                    text: "智慧物业缴费"
                    color: sidebar.theme ? sidebar.theme.textSecondary : "#6E6E73"
                    font.pixelSize: 12
                }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 10

            NavItem {
                text: "首页"
                selected: sidebar.currentPage === 0
                onClicked: sidebar.pageSelected(0)
            }

            NavItem {
                text: "账单缴费"
                selected: sidebar.currentPage === 1
                onClicked: sidebar.pageSelected(1)
            }

            NavItem {
                text: "缴费记录"
                selected: sidebar.currentPage === 2
                onClicked: sidebar.pageSelected(2)
            }

            NavItem {
                text: "报修"
                selected: sidebar.currentPage === 3
                onClicked: sidebar.pageSelected(3)
            }

            NavItem {
                text: "报修记录"
                selected: sidebar.currentPage === 4
                onClicked: sidebar.pageSelected(4)
            }

            NavItem {
                text: "我的房屋"
                selected: sidebar.currentPage === 5
                onClicked: sidebar.pageSelected(5)
            }

            NavItem {
                text: "设置"
                selected: sidebar.currentPage === 6
                onClicked: sidebar.pageSelected(6)
            }
        }

        Item {
            Layout.fillHeight: true
        }

        Rectangle {
            Layout.fillWidth: true
            height: 88
            radius: 22
            color: sidebar.theme ? sidebar.theme.controlFill : "#F2F2F7"

            RowLayout {
                anchors.fill: parent
                anchors.margins: 14
                spacing: 12

                Rectangle {
                    width: 44
                    height: 44
                    radius: 22
                    color: sidebar.theme ? sidebar.theme.surface : "#FFFFFF"
                    border.color: sidebar.theme ? sidebar.theme.borderSubtle : "#E5E5EA"
                    border.width: 1

                    Text {
                        anchors.centerIn: parent
                        text: "J"
                        color: sidebar.theme ? sidebar.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 18
                        font.bold: true
                    }
                }

                Column {
                    spacing: 4

                    Text {
                        text: "用户 Jie"
                        color: sidebar.theme ? sidebar.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 14
                        font.bold: true
                    }

                    Text {
                        text: "业主账号"
                        color: sidebar.theme ? sidebar.theme.textSecondary : "#6E6E73"
                        font.pixelSize: 12
                    }
                }
            }
        }
    }

    component NavItem: Rectangle {
        id: nav

        property string text: ""
        property bool selected: false

        signal clicked()

        Layout.fillWidth: true
        height: 46
        radius: 16
        color: selected ? (sidebar.theme ? sidebar.theme.selectedFill : "#E8E8ED") : "transparent"

        Text {
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.leftMargin: 18
            text: nav.text
            color: selected ? (sidebar.theme ? sidebar.theme.textPrimary : "#0A0A0A") : (sidebar.theme ? sidebar.theme.textSecondary : "#6E6E73")
            font.pixelSize: 15
            font.bold: selected
        }

        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: nav.clicked()
        }
    }
}
