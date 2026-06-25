import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "layouts"

ApplicationWindow {
    id:window
    width: 1200
    height: 800
    visible: true
    title: "NextToDo"

    property bool isDesktop: width >= 1024
    property bool isTablet: width >= 768 && width < 1024
    property bool isPhone: width < 768

    // Theme {
    //     id:theme
    // }

    Loader{
        anchors.fill: parent
        sourceComponent: {
            if(isDesktop)
                return desktopLayout
        }
    }

    Component{
        id:desktopLayout
        DesktopLayout {}
    }
}