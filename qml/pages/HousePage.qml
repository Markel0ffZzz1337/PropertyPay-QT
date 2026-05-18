import QtQuick
import QtQuick.Layouts

import "../components"

ColumnLayout {
    id: page

    property QtObject billStore
    property var theme: null

    width: parent ? parent.width : 0
    spacing: 18

    RowLayout {
        Layout.fillWidth: true

        Text {
            text: "房屋"
            color: page.theme ? page.theme.textPrimary : "#0A0A0A"
            font.pixelSize: 22
            font.bold: true
        }

        Item {
            Layout.fillWidth: true
        }

        Text {
            text: page.billStore ? page.billStore.houses.count + " 套" : "0 套"
            color: page.theme ? page.theme.textSecondary : "#6E6E73"
            font.pixelSize: 14
        }
    }

    Repeater {
        model: page.billStore ? page.billStore.houses : null

        AppCard {
            id: houseCard

            theme: page.theme
            Layout.fillWidth: true
            Layout.preferredHeight: 96
            color: model.isCurrent ? (page.theme ? page.theme.selectedFill : "#E8E8ED") : (page.theme ? page.theme.surface : "#FFFFFF")
            border.color: model.isCurrent ? (page.theme ? page.theme.textPrimary : "#111111") : (page.theme ? page.theme.borderSubtle : "#E5E5EA")
            border.width: model.isCurrent ? 2 : 1

            RowLayout {
                anchors.fill: parent
                anchors.margins: 18
                spacing: 16

                Column {
                    Layout.fillWidth: true
                    spacing: 7

                    Text {
                        width: parent.width
                        text: model.community + " · " + model.building + " " + model.room
                        color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 17
                        font.bold: true
                        elide: Text.ElideRight
                    }

                    Text {
                        width: parent.width
                        text: model.areaText + " · 业主 " + model.ownerName + " · 常住 " + model.residentCount
                        color: page.theme ? page.theme.textSecondary : "#6E6E73"
                        font.pixelSize: 13
                        elide: Text.ElideRight
                    }
                }

                Text {
                    text: model.bindStatus
                    color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                    font.pixelSize: 14
                    font.bold: true
                }
            }

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: {
                    if (page.billStore) {
                        page.billStore.switchHouse(index)
                    }
                }
            }
        }
    }

    RowLayout {
        Layout.fillWidth: true
        Layout.topMargin: 8

        Text {
            text: "停车位"
            color: page.theme ? page.theme.textPrimary : "#0A0A0A"
            font.pixelSize: 22
            font.bold: true
        }

        Item {
            Layout.fillWidth: true
        }

        Text {
            text: page.billStore ? page.billStore.parkingSpaces.count + " 个" : "0 个"
            color: page.theme ? page.theme.textSecondary : "#6E6E73"
            font.pixelSize: 14
        }
    }

    Repeater {
        model: page.billStore ? page.billStore.parkingSpaces : null

        AppCard {
            theme: page.theme
            Layout.fillWidth: true
            Layout.preferredHeight: 82

            RowLayout {
                anchors.fill: parent
                anchors.margins: 18
                spacing: 16

                Column {
                    Layout.fillWidth: true
                    spacing: 6

                    Text {
                        text: model.spaceNo
                        color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                        font.pixelSize: 17
                        font.bold: true
                    }

                    Text {
                        text: model.vehiclePlate
                        color: page.theme ? page.theme.textSecondary : "#6E6E73"
                        font.pixelSize: 13
                    }
                }

                Text {
                    text: model.bindStatus
                    color: page.theme ? page.theme.textPrimary : "#0A0A0A"
                    font.pixelSize: 14
                    font.bold: true
                }
            }
        }
    }
}
