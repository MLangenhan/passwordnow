# SPDX-License-Identifier: AGPL-3.0-or-later

find_package(Qt6 6.8 REQUIRED COMPONENTS Quick QuickControls2)
qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(pwn_desktop
    WIN32 MACOSX_BUNDLE
    src/main.cpp)

qt_add_qml_module(pwn_desktop
    URI PasswordNow
    VERSION 1.0
    QML_FILES
        qml/Main.qml)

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