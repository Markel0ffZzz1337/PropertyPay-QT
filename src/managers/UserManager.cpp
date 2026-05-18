#include "UserManager.h"

UserManager::UserManager(QObject *parent)
    : QObject(parent)
{
    m_currentUser = {
        {"ownerName", QStringLiteral("Jie")},
        {"ownerPhone", QStringLiteral("138****1202")}
    };

    m_houses = {
        QVariantMap{{"houseId", QStringLiteral("H-001")}, {"community", QStringLiteral("星河湾小区")}, {"building", QStringLiteral("3栋")}, {"room", QStringLiteral("1202")}, {"areaText", QStringLiteral("108㎡")}, {"ownerName", QStringLiteral("Jie")}, {"residentCount", QStringLiteral("3人")}, {"bindStatus", QStringLiteral("当前居住")}, {"isCurrent", true}},
        QVariantMap{{"houseId", QStringLiteral("H-002")}, {"community", QStringLiteral("星河湾小区")}, {"building", QStringLiteral("8栋")}, {"room", QStringLiteral("0801")}, {"areaText", QStringLiteral("89㎡")}, {"ownerName", QStringLiteral("Jie")}, {"residentCount", QStringLiteral("2人")}, {"bindStatus", QStringLiteral("已绑定")}, {"isCurrent", false}}
    };

    m_allParkingSpaces = {
        QVariantMap{{"houseId", QStringLiteral("H-001")}, {"spaceNo", QStringLiteral("B2-128")}, {"vehiclePlate", QStringLiteral("沪A·8P120")}, {"bindStatus", QStringLiteral("已绑定")}},
        QVariantMap{{"houseId", QStringLiteral("H-001")}, {"spaceNo", QStringLiteral("B1-056")}, {"vehiclePlate", QStringLiteral("未绑定车辆")}, {"bindStatus", QStringLiteral("空闲")}},
        QVariantMap{{"houseId", QStringLiteral("H-002")}, {"spaceNo", QStringLiteral("B3-219")}, {"vehiclePlate", QStringLiteral("沪A·2F801")}, {"bindStatus", QStringLiteral("已绑定")}}
    };
}

QVariantMap UserManager::currentUser() const
{
    QVariantMap user = m_currentUser;
    const QVariantMap house = selectedHouse();
    const QVariantList spaces = parkingSpacesForCurrentHouse();
    const QVariantMap firstSpace = spaces.isEmpty() ? QVariantMap{} : spaces.first().toMap();

    user.insert("currentHouseIndex", m_currentHouseIndex);
    user.insert("community", house.value("community"));
    user.insert("building", house.value("building"));
    user.insert("room", house.value("room"));
    user.insert("areaText", house.value("areaText"));
    user.insert("residentCount", house.value("residentCount"));
    user.insert("parkingSpace", firstSpace.value("spaceNo", QStringLiteral("暂无车位")));
    user.insert("parkingStatus", firstSpace.value("bindStatus", QStringLiteral("未绑定")));
    user.insert("vehiclePlate", firstSpace.value("vehiclePlate", QStringLiteral("未绑定车辆")));
    return user;
}

int UserManager::currentHouseIndex() const
{
    return m_currentHouseIndex;
}

QVariantList UserManager::houses() const
{
    return m_houses;
}

QVariantList UserManager::parkingSpaces() const
{
    return parkingSpacesForCurrentHouse();
}

QVariantMap UserManager::setCurrentHouse(int index)
{
    if (index < 0 || index >= m_houses.size()) {
        return currentUser();
    }

    m_currentHouseIndex = index;
    for (int i = 0; i < m_houses.size(); ++i) {
        QVariantMap house = m_houses.at(i).toMap();
        const bool isCurrent = i == m_currentHouseIndex;
        house["isCurrent"] = isCurrent;
        house["bindStatus"] = isCurrent ? QStringLiteral("当前居住") : QStringLiteral("已绑定");
        m_houses[i] = house;
    }

    return currentUser();
}

QVariantMap UserManager::selectedHouse() const
{
    if (m_currentHouseIndex < 0 || m_currentHouseIndex >= m_houses.size()) {
        return {};
    }

    return m_houses.at(m_currentHouseIndex).toMap();
}

QVariantList UserManager::parkingSpacesForCurrentHouse() const
{
    QVariantList spaces;
    const QString houseId = selectedHouse().value("houseId").toString();
    for (const QVariant &spaceValue : m_allParkingSpaces) {
        const QVariantMap space = spaceValue.toMap();
        if (space.value("houseId").toString() == houseId) {
            spaces.append(space);
        }
    }
    return spaces;
}
