cmake_minimum_required(VERSION 3.16)

project(PropertyPay VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_STANDARD 17)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.5)

if(COMMAND qt_policy)
    qt_policy(SET QTP0004 NEW)
endif()

qt_add_executable(PropertyPay
    main.cpp
    src/managers/BillManager.cpp
    src/managers/BillManager.h
    src/managers/UserManager.cpp
    src/managers/UserManager.h
)

qt_add_qml_module(PropertyPay
    URI PropertyPay
    VERSION 1.0
    QML_FILES
        qml/Main.qml
        qml/components/AppButton.qml
        qml/components/AppCard.qml
        qml/components/AppFilterChip.qml
        qml/components/AppSwitch.qml
        qml/components/BillItem.qml
        qml/components/SideBar.qml
        qml/components/StatCard.qml
        qml/components/UtilityTrendChart.qml
        qml/components/UsageCard.qml
        qml/pages/BillPage.qml
        qml/pages/DashboardPage.qml
        qml/pages/HousePage.qml
        qml/pages/RepairHistoryPage.qml
        qml/pages/RepairPage.qml
        qml/pages/RecordPage.qml
        qml/pages/SettingsPage.qml
        qml/stores/BillStore.qml
    RESOURCES
        README.md
        CODEX_GUIDE.md
        REVIEW.md
        IMPORTANT_CHANGE.md
        docs/API_CONTRACT.md
)

set_target_properties(PropertyPay PROPERTIES
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(PropertyPay
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)

install(TARGETS PropertyPay
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
