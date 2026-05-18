#pragma once

#include <QObject>
#include <QVariantList>
#include <QVariantMap>

class UserManager : public QObject
{
    Q_OBJECT

public:
    explicit UserManager(QObject *parent = nullptr);

    Q_INVOKABLE QVariantMap currentUser() const;
    Q_INVOKABLE int currentHouseIndex() const;
    Q_INVOKABLE QVariantList houses() const;
    Q_INVOKABLE QVariantList parkingSpaces() const;
    Q_INVOKABLE QVariantMap setCurrentHouse(int index);

private:
    QVariantMap selectedHouse() const;
    QVariantList parkingSpacesForCurrentHouse() const;

    QVariantMap m_currentUser;
    QVariantList m_houses;
    QVariantList m_allParkingSpaces;
    int m_currentHouseIndex = 0;
};
