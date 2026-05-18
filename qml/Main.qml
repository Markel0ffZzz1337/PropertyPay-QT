import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "components"
import "pages"
import "stores"

ApplicationWindow {
    id: root

    width: 1180
    height: 760
    minimumWidth: 1120
    minimumHeight: 680
    visible: true
    title: "智慧物业缴费系统"
    color: appTheme.pageBackground

    property int currentPage: 0

    QtObject {
        id: appTheme

        property bool darkMode: false
        property color pageBackground: darkMode ? "#111214" : "#F5F5F7"
        property color surface: darkMode ? "#1C1C1E" : "#FFFFFF"
        property color controlFill: darkMode ? "#2C2C2E" : "#F2F2F7"
        property color selectedFill: darkMode ? "#3A3A3C" : "#E8E8ED"
        property color statusFill: darkMode ? "#2C2C2E" : "#EFEFF4"
        property color disabledFill: darkMode ? "#48484A" : "#D1D1D6"
        property color textPrimary: darkMode ? "#F5F5F7" : "#0A0A0A"
        property color textSecondary: darkMode ? "#A1A1A6" : "#6E6E73"
        property color textTertiary: darkMode ? "#6E6E73" : "#A1A1A6"
        property color borderSubtle: darkMode ? "#3A3A3C" : "#E5E5EA"
        property color borderStrong: darkMode ? "#48484A" : "#C7C7CC"
        property color accent: darkMode ? "#F5F5F7" : "#111111"
        property color accentPressed: darkMode ? "#D1D1D6" : "#2C2C2E"
        property color onAccent: darkMode ? "#111214" : "#FFFFFF"
    }

    BillStore {
        id: billStore
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        SideBar {
            Layout.preferredWidth: 252
            Layout.fillHeight: true
            theme: appTheme
            currentPage: root.currentPage
            onPageSelected: function(page) {
                root.currentPage = page
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: appTheme.pageBackground

            Flickable {
                anchors.fill: parent
                contentWidth: width
                contentHeight: mainColumn.height + 64
                clip: true

                ColumnLayout {
                    id: mainColumn

                    width: parent.width - 64
                    spacing: 24
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.margins: 32

                    RowLayout {
                        Layout.fillWidth: true

                        Column {
                            spacing: 6

                            Text {
                                text: pageTitle()
                                color: appTheme.textPrimary
                                font.pixelSize: 32
                                font.bold: true
                            }

                            Text {
                                text: billStore.houseSummary
                                color: appTheme.textSecondary
                                font.pixelSize: 15
                            }
                        }

                        Item {
                            Layout.fillWidth: true
                        }

                    }

                    Loader {
                        Layout.fillWidth: true
                        sourceComponent: pageComponent()
                        onLoaded: {
                            if (item && item.hasOwnProperty("billStore")) {
                                item.billStore = billStore
                            }
                            if (item && item.hasOwnProperty("theme")) {
                                item.theme = appTheme
                            }
                        }
                    }
                }
            }
        }
    }

    function pageTitle() {
        if (currentPage === 0) return "首页"
        if (currentPage === 1) return "账单缴费"
        if (currentPage === 2) return "历史缴费记录"
        if (currentPage === 3) return "报修"
        if (currentPage === 4) return "历史报修记录"
        if (currentPage === 5) return "我的房屋"
        return "设置"
    }

    function pageComponent() {
        if (currentPage === 0) return dashboardPage
        if (currentPage === 1) return billPage
        if (currentPage === 2) return recordPage
        if (currentPage === 3) return repairPage
        if (currentPage === 4) return repairHistoryPage
        if (currentPage === 5) return housePage
        return settingsPage
    }

    Component {
        id: dashboardPage

        DashboardPage {}
    }

    Component {
        id: billPage

        BillPage {}
    }

    Component {
        id: recordPage

        RecordPage {}
    }

    Component {
        id: housePage

        HousePage {}
    }

    Component {
        id: repairPage

        RepairPage {}
    }

    Component {
        id: repairHistoryPage

        RepairHistoryPage {}
    }

    Component {
        id: settingsPage

        SettingsPage {}
    }
}
