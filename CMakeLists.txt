cmake_minimum_required(VERSION 3.21)
project(Forge3D VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Gui Quick Quick3D)
qt_standard_project_setup()

qt_add_executable(Forge3DApp src/main.cpp)

qt_add_qml_module(Forge3DApp
    URI Forge3D
    VERSION 1.0
    QML_FILES src/Main.qml
    RESOURCES
        assets/logo_with_name.png
        assets/logo_banner.png
        assets/logo_banner2.png
        assets/logo_icon_only.png
)

target_link_libraries(Forge3DApp PRIVATE
    Qt6::Core Qt6::Gui Qt6::Quick Qt6::Quick3D
)

# Android: package source + icon
if(ANDROID)
    set_target_properties(Forge3DApp PROPERTIES
        QT_ANDROID_PACKAGE_SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/android
    )
endif()

# Windows: .rc resource with icon
if(WIN32)
    configure_file(${CMAKE_CURRENT_SOURCE_DIR}/win.rc.in ${CMAKE_CURRENT_BINARY_DIR}/win.rc @ONLY)
    target_sources(Forge3DApp PRIVATE ${CMAKE_CURRENT_BINARY_DIR}/win.rc)
endif()

# Linux: install icon
if(UNIX AND NOT ANDROID)
    install(FILES assets/logo_icon_only_linux.png DESTINATION share/icons/hicolor/256x256/apps RENAME forge3d.png)
endif()
