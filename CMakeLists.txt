cmake_minimum_required(VERSION 3.21)
project(Forge3D VERSION 0.2 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Core Gui Quick Quick3D)
qt_standard_project_setup()

qt_add_executable(Forge3DApp src/main.cpp)

qt_add_qml_module(Forge3DApp
    URI Forge3D
    VERSION 1.0
    QML_FILES
        src/Main.qml
        src/Home.qml
        src/Build.qml
        src/View.qml
        src/Recents.qml
        src/Help.qml
        src/Rating.qml
        src/Contact.qml
    RESOURCES
        assets/logo_with_name.png
        assets/logo_banner.png
        assets/logo_banner2.png
        assets/logo_icon_only.png
)

target_link_libraries(Forge3DApp PRIVATE
    Qt6::Core Qt6::Gui Qt6::Quick Qt6::Quick3D
)

# 🔑 هذا هو السطر الحاسم: خاصية هدف CMake الرسمية لـ Qt 6
set_target_properties(Forge3DApp PROPERTIES
    QT_ANDROID_MIN_SDK_VERSION 28
    QT_ANDROID_TARGET_SDK_VERSION 34
)

if(ANDROID)
    set_target_properties(Forge3DApp PROPERTIES
        QT_ANDROID_PACKAGE_SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/android
    )
endif()
