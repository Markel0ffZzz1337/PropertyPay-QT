#include <QGuiApplication>
#include <QCoreApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

#include "src/managers/BillManager.h"
#include "src/managers/UserManager.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    BillManager billManager;
    UserManager userManager;

    engine.rootContext()->setContextProperty("billManager", &billManager);
    engine.rootContext()->setContextProperty("userManager", &userManager);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() {
            QCoreApplication::exit(-1);
        },
        Qt::QueuedConnection
        );

    engine.loadFromModule("PropertyPay", "Main");

    return app.exec();
}
