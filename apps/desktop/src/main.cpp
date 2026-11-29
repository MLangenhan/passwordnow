// SPDX-License-Identifier: AGPL-3.0-or-later

#include <QCoreApplication>
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickStyle>

#include <cstdlib>

int main(int argc, char* argv[]) {
    QGuiApplication app(argc, argv);
    QGuiApplication::setApplicationName("PasswordNow");
    QGuiApplication::setOrganizationName("PasswordNow");

    // "Basic" is the most neutral Qt Quick Controls style: every control can be
    // fully restyled, and it looks the same on Windows, macOS and Linux.
    QQuickStyle::setStyle("Basic");

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed, &app,
        [] { QCoreApplication::exit(EXIT_FAILURE); }, Qt::QueuedConnection);
    engine.loadFromModule("PasswordNow", "Main");

    return QGuiApplication::exec();
}