import QtQuick

Item {
    id: store

    property string community: "星河湾小区"
    property string building: "3栋"
    property string room: "1202"
    property string ownerName: "Jie"
    property string ownerPhone: "138****1202"
    property string areaText: "108㎡"
    property string residentCount: "3人"
    property string parkingSpace: "B2-128"
    property string parkingStatus: "已绑定"
    property string vehiclePlate: "沪A·8P120"
    property int currentHouseIndex: 0
    property int basePaidCount: 15
    property real pendingTotal: 669.10
    property alias pendingBills: pendingBillsModel
    property alias paidBills: paidBillsModel
    property alias announcements: announcementsModel
    property alias repairTickets: repairTicketsModel
    property alias utilityUsages: utilityUsagesModel
    property alias utilityTrends: utilityTrendsModel
    property alias houses: housesModel
    property alias parkingSpaces: parkingSpacesModel
    readonly property int paidCount: basePaidCount + paidBillsModel.count
    readonly property string houseSummary: community + " · " + building + " " + room
    readonly property string pendingTotalText: formatAmount(pendingTotal)
    readonly property string paidCountText: paidCount + " 笔"

    Component.onCompleted: loadFromManagers()

    function formatAmount(value) {
        return "￥" + Number(value).toFixed(2)
    }

    function replaceModel(model, rows) {
        model.clear()
        if (!rows) {
            return
        }

        for (let i = 0; i < rows.length; i++) {
            model.append(rows[i])
        }
    }

    function calculatePendingTotal() {
        let total = 0
        for (let i = 0; i < pendingBillsModel.count; i++) {
            total += Number(pendingBillsModel.get(i).amount)
        }
        return total
    }

    function loadFromManagers() {
        loadUserFromManager()

        if (typeof billManager !== "undefined") {
            replaceModel(pendingBillsModel, billManager.pendingBills())
            replaceModel(paidBillsModel, billManager.paidBills())
            replaceModel(utilityUsagesModel, billManager.utilityUsages())
            replaceModel(utilityTrendsModel, billManager.utilityTrends())
            replaceModel(announcementsModel, billManager.announcements())
            replaceModel(repairTicketsModel, billManager.repairTickets())
            pendingTotal = calculatePendingTotal()
        }
    }

    function loadUserFromManager() {
        if (typeof userManager === "undefined") {
            return
        }

        const user = userManager.currentUser()
        community = user.community || community
        building = user.building || building
        room = user.room || room
        ownerName = user.ownerName || ownerName
        ownerPhone = user.ownerPhone || ownerPhone
        areaText = user.areaText || areaText
        residentCount = user.residentCount || residentCount
        parkingSpace = user.parkingSpace || parkingSpace
        parkingStatus = user.parkingStatus || parkingStatus
        vehiclePlate = user.vehiclePlate || vehiclePlate
        if (user.currentHouseIndex !== undefined) {
            currentHouseIndex = Number(user.currentHouseIndex)
        }
        replaceModel(housesModel, userManager.houses())
        replaceModel(parkingSpacesModel, userManager.parkingSpaces())
    }

    function switchHouse(index) {
        if (typeof userManager === "undefined") {
            return
        }

        userManager.setCurrentHouse(index)
        loadUserFromManager()
    }

    function paidBillDetail(index) {
        if (typeof billManager !== "undefined") {
            const detail = billManager.paidBillDetail(index)
            if (detail && detail.name !== undefined) {
                detail.houseText = houseSummary
                return detail
            }
        }

        if (index < 0 || index >= paidBillsModel.count) {
            return {}
        }

        const bill = paidBillsModel.get(index)
        return {
            "name": bill.name,
            "month": bill.month,
            "monthKey": bill.monthKey,
            "amount": bill.amount,
            "amountText": bill.amountText,
            "usageText": bill.usageText,
            "dueDate": bill.dueDate,
            "status": bill.status,
            "orderNo": "PP-" + String(bill.monthKey).replace("-", "") + "-" + String(index + 1001),
            "paymentTime": "2026-05-18 14:20",
            "paymentMethod": "物业账户模拟支付",
            "houseText": houseSummary,
            "serviceProvider": "星河湾物业服务中心"
        }
    }

    function payPendingBill(index) {
        if (index < 0 || index >= pendingBillsModel.count) {
            return
        }

        const bill = pendingBillsModel.get(index)
        const paidBill = typeof billManager !== "undefined"
                ? billManager.payPendingBill(index)
                : {
                    "name": bill.name,
                    "month": bill.month,
                    "monthKey": bill.monthKey,
                    "amount": bill.amount,
                    "amountText": bill.amountText,
                    "usageText": bill.usageText,
                    "dueDate": bill.dueDate,
                    "status": "已缴"
                }
        pendingTotal = Math.max(0, pendingTotal - Number(bill.amount))
        paidBillsModel.insert(0, paidBill)
        pendingBillsModel.remove(index)
    }

    function submitRepair(category, content) {
        const trimmedContent = String(content).trim()
        const ticket = typeof billManager !== "undefined"
                ? billManager.createRepairTicket(category, trimmedContent)
                : {
                    "ticketNo": "RP-20260518-" + String(repairTicketsModel.count + 4).padStart(3, "0"),
                    "category": category,
                    "content": trimmedContent.length > 0 ? trimmedContent : category + "需要上门检查",
                    "createdAt": "2026-05-18 16:30",
                    "status": "已提交"
                }
        repairTicketsModel.insert(0, ticket)
    }

    ListModel {
        id: pendingBillsModel

        ListElement {
            name: "物业费"
            month: "2026年5月"
            monthKey: "2026-05"
            amount: 300.00
            amountText: "￥300.00"
            usageText: ""
            dueDate: "05-30"
            status: "待缴"
        }

        ListElement {
            name: "水费"
            month: "2026年5月"
            monthKey: "2026-05"
            amount: 48.60
            amountText: "￥48.60"
            usageText: "12.4吨"
            dueDate: "05-30"
            status: "待缴"
        }

        ListElement {
            name: "电费"
            month: "2026年5月"
            monthKey: "2026-05"
            amount: 78.20
            amountText: "￥78.20"
            usageText: "186度"
            dueDate: "05-30"
            status: "待缴"
        }

        ListElement {
            name: "停车费"
            month: "2026年5月"
            monthKey: "2026-05"
            amount: 180.00
            amountText: "￥180.00"
            usageText: "B2-128"
            dueDate: "05-31"
            status: "待缴"
        }

        ListElement {
            name: "燃气费"
            month: "2026年5月"
            monthKey: "2026-05"
            amount: 62.30
            amountText: "￥62.30"
            usageText: "18.6m³"
            dueDate: "06-02"
            status: "待缴"
        }
    }

    ListModel {
        id: paidBillsModel

        ListElement {
            name: "物业费"
            month: "2026年4月"
            monthKey: "2026-04"
            amount: 300.00
            amountText: "￥300.00"
            usageText: ""
            dueDate: "04-30"
            status: "已缴"
        }

        ListElement {
            name: "水费"
            month: "2026年4月"
            monthKey: "2026-04"
            amount: 51.40
            amountText: "￥51.40"
            usageText: "13.1吨"
            dueDate: "04-30"
            status: "已缴"
        }

        ListElement {
            name: "电费"
            month: "2026年4月"
            monthKey: "2026-04"
            amount: 82.90
            amountText: "￥82.90"
            usageText: "197度"
            dueDate: "04-30"
            status: "已缴"
        }

        ListElement {
            name: "燃气费"
            month: "2026年4月"
            monthKey: "2026-04"
            amount: 60.10
            amountText: "￥60.10"
            usageText: "17.9m³"
            dueDate: "04-30"
            status: "已缴"
        }

        ListElement {
            name: "停车费"
            month: "2026年4月"
            monthKey: "2026-04"
            amount: 180.00
            amountText: "￥180.00"
            usageText: "B2-128"
            dueDate: "04-30"
            status: "已缴"
        }

        ListElement {
            name: "水费"
            month: "2026年3月"
            monthKey: "2026-03"
            amount: 46.80
            amountText: "￥46.80"
            usageText: "11.7吨"
            dueDate: "03-30"
            status: "已缴"
        }

        ListElement {
            name: "电费"
            month: "2026年3月"
            monthKey: "2026-03"
            amount: 76.40
            amountText: "￥76.40"
            usageText: "182度"
            dueDate: "03-30"
            status: "已缴"
        }

        ListElement {
            name: "燃气费"
            month: "2026年2月"
            monthKey: "2026-02"
            amount: 55.70
            amountText: "￥55.70"
            usageText: "16.8m³"
            dueDate: "02-28"
            status: "已缴"
        }
    }

    ListModel {
        id: utilityUsagesModel

        ListElement {
            name: "水"
            value: "12.4"
            unit: "吨"
            period: "2026年5月"
            trend: "较上月 -0.7吨"
        }

        ListElement {
            name: "电"
            value: "186"
            unit: "度"
            period: "2026年5月"
            trend: "较上月 -11度"
        }

        ListElement {
            name: "燃气"
            value: "18.6"
            unit: "m³"
            period: "2026年5月"
            trend: "较上月 +0.7m³"
        }
    }

    ListModel {
        id: utilityTrendsModel

        ListElement {
            name: "水"
            unit: "吨"
            months: "2025-10,2025-11,2025-12,2026-01,2026-02,2026-03,2026-04,2026-05"
            values: "9.6,10.4,10.9,10.2,11.0,9.8,13.1,12.4"
        }

        ListElement {
            name: "电"
            unit: "度"
            months: "2025-10,2025-11,2025-12,2026-01,2026-02,2026-03,2026-04,2026-05"
            values: "151,163,171,168,176,182,197,186"
        }

        ListElement {
            name: "燃气"
            unit: "m³"
            months: "2025-10,2025-11,2025-12,2026-01,2026-02,2026-03,2026-04,2026-05"
            values: "14.8,15.3,15.9,16.1,16.8,17.2,17.9,18.6"
        }
    }

    ListModel {
        id: housesModel

        ListElement {
            community: "星河湾小区"
            building: "3栋"
            room: "1202"
            areaText: "108㎡"
            ownerName: "Jie"
            residentCount: "3人"
            bindStatus: "当前居住"
        }

        ListElement {
            community: "星河湾小区"
            building: "8栋"
            room: "0801"
            areaText: "89㎡"
            ownerName: "Jie"
            residentCount: "2人"
            bindStatus: "已绑定"
        }
    }

    ListModel {
        id: parkingSpacesModel

        ListElement {
            spaceNo: "B2-128"
            vehiclePlate: "沪A·8P120"
            bindStatus: "已绑定"
        }

        ListElement {
            spaceNo: "B1-056"
            vehiclePlate: "未绑定车辆"
            bindStatus: "空闲"
        }
    }

    ListModel {
        id: announcementsModel

        ListElement {
            title: "电梯维保"
            content: "5月25日小区将进行电梯例行维保，请业主合理安排出行时间。"
        }

        ListElement {
            title: "车库清洁"
            content: "地下车库 B 区将于本周六进行清洁，请提前移动车辆。"
        }
    }

    ListModel {
        id: repairTicketsModel

        ListElement {
            ticketNo: "RP-20260516-003"
            category: "水管漏水"
            content: "厨房水槽下方有轻微渗水，需要检查阀门。"
            createdAt: "2026-05-16 09:20"
            status: "处理中"
        }

        ListElement {
            ticketNo: "RP-20260512-002"
            category: "门禁故障"
            content: "单元门门禁刷卡偶发失败。"
            createdAt: "2026-05-12 18:05"
            status: "已完成"
        }

        ListElement {
            ticketNo: "RP-20260503-001"
            category: "公共照明"
            content: "12层电梯厅顶灯闪烁。"
            createdAt: "2026-05-03 20:40"
            status: "已完成"
        }
    }
}
