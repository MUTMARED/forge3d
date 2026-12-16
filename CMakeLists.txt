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
)

target_link_libraries(Forge3DApp PRIVATE
    Qt6::Core Qt6::Gui Qt6::Quick Qt6::Quick3D
)
