cmake_minimum_required(VERSION 3.16)

project(MyNextTodo VERSION 0.1 LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.2 COMPONENTS Quick REQUIRED)

qt_add_executable(appMyNextTodo
    main.cpp
)

qt_add_qml_module(appMyNextTodo
    URI MyNextTodo
    VERSION 1.0
    QML_FILES main.qml
    QML_FILES layouts/DesktopLayout.qml
    QML_FILES layouts/TabletLayout.qml
    QML_FILES layouts/PhoneLayout.qml
    QML_FILES components/TopBar.qml
    QML_FILES components/FilterBar.qml
    QML_FILES style/Theme.qml
    QML_FILES components/TodoList.qml
    QML_FILES components/DetailInfo.qml
    QML_FILES components/StatusBar.qml
    QML_FILES components/TaskCard.qml
)

set_target_properties(appMyNextTodo PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appMyNextTodo
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appMyNextTodo
    PRIVATE Qt6::Quick)

include(GNUInstallDirs)
install(TARGETS appMyNextTodo
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
