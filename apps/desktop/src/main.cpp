// SPDX-License-Identifier: AGPL-3.0-or-later

#include <QCoreApplication>
#include <QDebug>
#include <QDir>
#include <QFont>
#include <QFontDatabase>
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickStyle>

#include <cstdlib>

namespace {

    /**
     * @brief Registers all fonts bundled in the ":/fonts" resource folder.
     *
     * The fonts are compiled into the executable, so the app looks the same on
     * every computer, whether or not Geist is installed there.
     */
    void loadBundledFonts() {
        const QDir fontDir(QStringLiteral(":/fonts"));
        const QStringList files = fontDir.entryList({ QStringLiteral("*.ttf") }, QDir::Files);
        for (const QString& file : files) {
            if (QFontDatabase::addApplicationFont(fontDir.filePath(file)) == -1) {
                qWarning("Could not load bundled font %s", qPrintable(file));
            }
        }
    }

}  // namespace

int main(int argc, char* argv[]) {
    QGuiApplication app(argc, argv);
    QGuiApplication::setApplicationName(QStringLiteral("PasswordNow"));
    QGuiApplication::setOrganizationName(QStringLiteral("PasswordNow"));

    loadBundledFonts();
    QFont uiFont(QStringLiteral("Geist"));
    uiFont.setPixelSize(14);
    QGuiApplication::setFont(uiFont);

    // "Basic" is the most neutral Qt Quick Controls style: every control can be
    // fully restyled, and it looks the same on Windows, macOS and Linux.
    QQuickStyle::setStyle(QStringLiteral("Basic"));

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed, &app,
        [] { QCoreApplication::exit(EXIT_FAILURE); }, Qt::QueuedConnection);
    engine.loadFromModule("PasswordNow", "Main");

    return QGuiApplication::exec();
}