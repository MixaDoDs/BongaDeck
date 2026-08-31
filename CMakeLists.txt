cmake_minimum_required(VERSION 3.22)
project(bongadeck VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

find_package(Qt6 6.6 REQUIRED COMPONENTS Core Gui Qml Quick)
find_package(LayerShellQt REQUIRED)

qt_policy(SET QTP0001 NEW)

qt_add_executable(bongadeck main.cpp)
qt_add_qml_module(bongadeck
    URI BongaDeck
    VERSION 1.0
    QML_FILES
        Overlay.qml
    RESOURCES
        assets/bongo-cat-both-up.png
        assets/bongo-cat-left-down.png
        assets/bongo-cat-right-down.png
        assets/bongo-cat-both-down.png
        assets/mouse.png
)

target_compile_definitions(bongadeck PRIVATE
    BONGO_SOURCE_DIR="${CMAKE_CURRENT_SOURCE_DIR}"
)

target_link_libraries(bongadeck PRIVATE
    Qt6::Core Qt6::Gui Qt6::Qml Qt6::Quick LayerShellQt::Interface
)

install(TARGETS bongadeck RUNTIME DESTINATION bin)
install(PROGRAMS helper/bongo-input DESTINATION share/bongadeck/helper)
install(FILES config.ini.example DESTINATION share/bongadeck)
install(FILES packaging/bongadeck.desktop DESTINATION share/applications)
install(FILES packaging/bongadeck.svg DESTINATION share/icons/hicolor/scalable/apps)
