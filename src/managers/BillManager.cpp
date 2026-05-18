#include "BillManager.h"

namespace {
QVariantMap makeBill(const QString &name,
                     const QString &month,
                     const QString &monthKey,
                     double amount,
                     const QString &usageText,
                     const QString &dueDate,
                     const QString &status)
{
    return {
        {"name", name},
        {"month", month},
        {"monthKey", monthKey},
        {"amount", amount},
        {"amountText", QStringLiteral("￥%1").arg(amount, 0, 'f', 2)},
        {"usageText", usageText},
        {"dueDate", dueDate},
        {"status", status}
    };
}
}

BillManager::BillManager(QObject *parent)
    : QObject(parent)
{
    m_pendingBills = {
        makeBill(QStringLiteral("物业费"), QStringLiteral("2026年5月"), QStringLiteral("2026-05"), 300.00, QString(), QStringLiteral("05-30"), QStringLiteral("待缴")),
        makeBill(QStringLiteral("水费"), QStringLiteral("2026年5月"), QStringLiteral("2026-05"), 48.60, QStringLiteral("12.4吨"), QStringLiteral("05-30"), QStringLiteral("待缴")),
        makeBill(QStringLiteral("电费"), QStringLiteral("2026年5月"), QStringLiteral("2026-05"), 78.20, QStringLiteral("186度"), QStringLiteral("05-30"), QStringLiteral("待缴")),
        makeBill(QStringLiteral("停车费"), QStringLiteral("2026年5月"), QStringLiteral("2026-05"), 180.00, QStringLiteral("B2-128"), QStringLiteral("05-31"), QStringLiteral("待缴")),
        makeBill(QStringLiteral("燃气费"), QStringLiteral("2026年5月"), QStringLiteral("2026-05"), 62.30, QStringLiteral("18.6m³"), QStringLiteral("06-02"), QStringLiteral("待缴"))
    };

    m_paidBills = {
        makeBill(QStringLiteral("物业费"), QStringLiteral("2026年4月"), QStringLiteral("2026-04"), 300.00, QString(), QStringLiteral("04-30"), QStringLiteral("已缴")),
        makeBill(QStringLiteral("水费"), QStringLiteral("2026年4月"), QStringLiteral("2026-04"), 51.40, QStringLiteral("13.1吨"), QStringLiteral("04-30"), QStringLiteral("已缴")),
        makeBill(QStringLiteral("电费"), QStringLiteral("2026年4月"), QStringLiteral("2026-04"), 82.90, QStringLiteral("197度"), QStringLiteral("04-30"), QStringLiteral("已缴")),
        makeBill(QStringLiteral("燃气费"), QStringLiteral("2026年4月"), QStringLiteral("2026-04"), 60.10, QStringLiteral("17.9m³"), QStringLiteral("04-30"), QStringLiteral("已缴")),
        makeBill(QStringLiteral("停车费"), QStringLiteral("2026年4月"), QStringLiteral("2026-04"), 180.00, QStringLiteral("B2-128"), QStringLiteral("04-30"), QStringLiteral("已缴")),
        makeBill(QStringLiteral("水费"), QStringLiteral("2026年3月"), QStringLiteral("2026-03"), 46.80, QStringLiteral("11.7吨"), QStringLiteral("03-30"), QStringLiteral("已缴")),
        makeBill(QStringLiteral("电费"), QStringLiteral("2026年3月"), QStringLiteral("2026-03"), 76.40, QStringLiteral("182度"), QStringLiteral("03-30"), QStringLiteral("已缴")),
        makeBill(QStringLiteral("燃气费"), QStringLiteral("2026年2月"), QStringLiteral("2026-02"), 55.70, QStringLiteral("16.8m³"), QStringLiteral("02-28"), QStringLiteral("已缴"))
    };

    m_utilityUsages = {
        QVariantMap{{"name", QStringLiteral("水")}, {"value", QStringLiteral("12.4")}, {"unit", QStringLiteral("吨")}, {"period", QStringLiteral("2026年5月")}, {"trend", QStringLiteral("较上月 -0.7吨")}},
        QVariantMap{{"name", QStringLiteral("电")}, {"value", QStringLiteral("186")}, {"unit", QStringLiteral("度")}, {"period", QStringLiteral("2026年5月")}, {"trend", QStringLiteral("较上月 -11度")}},
        QVariantMap{{"name", QStringLiteral("燃气")}, {"value", QStringLiteral("18.6")}, {"unit", QStringLiteral("m³")}, {"period", QStringLiteral("2026年5月")}, {"trend", QStringLiteral("较上月 +0.7m³")}}
    };

    m_utilityTrends = {
        QVariantMap{{"name", QStringLiteral("水")}, {"unit", QStringLiteral("吨")}, {"months", QStringLiteral("2025-10,2025-11,2025-12,2026-01,2026-02,2026-03,2026-04,2026-05")}, {"values", QStringLiteral("9.6,10.4,10.9,10.2,11.0,9.8,13.1,12.4")}},
        QVariantMap{{"name", QStringLiteral("电")}, {"unit", QStringLiteral("度")}, {"months", QStringLiteral("2025-10,2025-11,2025-12,2026-01,2026-02,2026-03,2026-04,2026-05")}, {"values", QStringLiteral("151,163,171,168,176,182,197,186")}},
        QVariantMap{{"name", QStringLiteral("燃气")}, {"unit", QStringLiteral("m³")}, {"months", QStringLiteral("2025-10,2025-11,2025-12,2026-01,2026-02,2026-03,2026-04,2026-05")}, {"values", QStringLiteral("14.8,15.3,15.9,16.1,16.8,17.2,17.9,18.6")}}
    };

    m_announcements = {
        QVariantMap{{"title", QStringLiteral("电梯维保")}, {"content", QStringLiteral("5月25日小区将进行电梯例行维保，请业主合理安排出行时间。")}},
        QVariantMap{{"title", QStringLiteral("车库清洁")}, {"content", QStringLiteral("地下车库 B 区将于本周六进行清洁，请提前移动车辆。")}}
    };

    m_repairTickets = {
        QVariantMap{{"ticketNo", QStringLiteral("RP-20260516-003")}, {"category", QStringLiteral("水管漏水")}, {"content", QStringLiteral("厨房水槽下方有轻微渗水，需要检查阀门。")}, {"createdAt", QStringLiteral("2026-05-16 09:20")}, {"status", QStringLiteral("处理中")}},
        QVariantMap{{"ticketNo", QStringLiteral("RP-20260512-002")}, {"category", QStringLiteral("门禁故障")}, {"content", QStringLiteral("单元门门禁刷卡偶发失败。")}, {"createdAt", QStringLiteral("2026-05-12 18:05")}, {"status", QStringLiteral("已完成")}},
        QVariantMap{{"ticketNo", QStringLiteral("RP-20260503-001")}, {"category", QStringLiteral("公共照明")}, {"content", QStringLiteral("12层电梯厅顶灯闪烁。")}, {"createdAt", QStringLiteral("2026-05-03 20:40")}, {"status", QStringLiteral("已完成")}}
    };
}

QVariantList BillManager::pendingBills() const { return m_pendingBills; }
QVariantList BillManager::paidBills() const { return m_paidBills; }
QVariantList BillManager::utilityUsages() const { return m_utilityUsages; }
QVariantList BillManager::utilityTrends() const { return m_utilityTrends; }
QVariantList BillManager::announcements() const { return m_announcements; }
QVariantList BillManager::repairTickets() const { return m_repairTickets; }

QVariantMap BillManager::paidBillDetail(int index) const
{
    if (index < 0 || index >= m_paidBills.size()) {
        return {};
    }

    QVariantMap detail = m_paidBills.at(index).toMap();
    const QString monthKey = detail.value("monthKey").toString();
    const QString normalizedMonth = monthKey.isEmpty() ? QStringLiteral("202605") : QString(monthKey).remove(QLatin1Char('-'));

    detail.insert("orderNo", QStringLiteral("PP-%1-%2").arg(normalizedMonth, QString::number(index + 1001)));
    detail.insert("paymentTime", QStringLiteral("2026-05-18 14:20"));
    detail.insert("paymentMethod", QStringLiteral("物业账户模拟支付"));
    detail.insert("houseText", QStringLiteral("星河湾小区 3栋1202"));
    detail.insert("serviceProvider", QStringLiteral("星河湾物业服务中心"));
    return detail;
}

QVariantMap BillManager::payPendingBill(int index)
{
    if (index < 0 || index >= m_pendingBills.size()) {
        return {};
    }

    QVariantMap paidBill = m_pendingBills.takeAt(index).toMap();
    paidBill["status"] = QStringLiteral("已缴");
    m_paidBills.prepend(paidBill);
    return paidBill;
}

QVariantMap BillManager::createRepairTicket(const QString &category, const QString &content)
{
    const QString trimmedContent = content.trimmed();
    QVariantMap ticket{
        {"ticketNo", QStringLiteral("RP-20260518-%1").arg(m_repairTickets.size() + 4, 3, 10, QLatin1Char('0'))},
        {"category", category},
        {"content", trimmedContent.isEmpty() ? category + QStringLiteral("需要上门检查") : trimmedContent},
        {"createdAt", QStringLiteral("2026-05-18 16:30")},
        {"status", QStringLiteral("已提交")}
    };
    m_repairTickets.prepend(ticket);
    return ticket;
}
