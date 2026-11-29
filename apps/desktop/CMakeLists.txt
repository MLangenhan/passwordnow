# SPDX-License-Identifier: AGPL-3.0-or-later

find_package(Qt6 6.8 REQUIRED COMPONENTS Quick QuickControls2)
qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(pwn_desktop
    WIN32 MACOSX_BUNDLE
    src/main.cpp)

# Singletons: there is exactly one Theme and one Icons, available everywhere.
set_source_files_properties(qml/Theme.qml qml/Icons.qml
    PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_qml_module(pwn_desktop
    URI PasswordNow
    VERSION 1.0
    QML_FILES
        qml/Main.qml
        qml/Theme.qml
        qml/Icons.qml
        qml/LineIcon.qml
        qml/Wordmark.qml
        qml/AccentButton.qml
        qml/IconButton.qml
        qml/KeyHint.qml
        qml/SecurityIndicator.qml
        qml/Header.qml
        qml/DockButton.qml
        qml/Dock.qml
        qml/AppShell.qml
        qml/PagePlaceholder.qml
        qml/LockScreen.qml)

# Fonts are compiled into the executable and available under ":/fonts/...".
qt_add_resources(pwn_desktop "fonts"
    PREFIX "/fonts"
    BASE "fonts"
    FILES
        fonts/Geist-Light.ttf
        fonts/Geist-Regular.ttf
        fonts/Geist-Medium.ttf
        fonts/Geist-SemiBold.ttf
        fonts/Geist-Bold.ttf
        fonts/GeistMono-Regular.ttf
        fonts/GeistMono-Medium.ttf)

target_link_libraries(pwn_desktop PRIVATE
    Qt6::Quick
    Qt6::QuickControls2)

# Windows: copy the Qt DLLs and QML modules next to the .exe after each build,
# so the app starts directly from Visual Studio or Explorer.
if(WIN32)
    find_program(WINDEPLOYQT_EXECUTABLE windeployqt
        HINTS "${QT6_INSTALL_PREFIX}/${QT6_INSTALL_BINS}"
        REQUIRED)
    add_custom_command(TARGET pwn_desktop POST_BUILD
        COMMAND "${WINDEPLOYQT_EXECUTABLE}"
            --qmldir "${CMAKE_CURRENT_SOURCE_DIR}/qml"
            --no-translations
            "$<TARGET_FILE:pwn_desktop>"
        COMMENT "Deploying Qt libraries next to pwn_desktop.exe")
endif()
