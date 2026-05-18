#pragma once

#include <QObject>
#include <QVariantList>
#include <QVariantMap>

class BillManager : public QObject
{
    Q_OBJECT

public:
    explicit BillManager(QObject *parent = nullptr);

    Q_INVOKABLE QVariantList pendingBills() const;
    Q_INVOKABLE QVariantList paidBills() const;
    Q_INVOKABLE QVariantList utilityUsages() const;
    Q_INVOKABLE QVariantList utilityTrends() const;
    Q_INVOKABLE QVariantList announcements() const;
    Q_INVOKABLE QVariantList repairTickets() const;
    Q_INVOKABLE QVariantMap paidBillDetail(int index) const;
    Q_INVOKABLE QVariantMap payPendingBill(int index);
    Q_INVOKABLE QVariantMap createRepairTicket(const QString &category, const QString &content);

private:
    QVariantList m_pendingBills;
    QVariantList m_paidBills;
    QVariantList m_utilityUsages;
    QVariantList m_utilityTrends;
    QVariantList m_announcements;
    QVariantList m_repairTickets;
};
