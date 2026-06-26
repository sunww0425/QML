import QtQuick 2.15
import QtQuick.Layouts
import QtQuick.Controls

import "../components"

/**
 * @file DesktopLayout.qml
 * @brief 桌面端布局：顶部栏 + 筛选栏 + 双栏列表详情 + 状态栏
 */

//垂直布局
ColumnLayout{
    spacing: 0

    //顶部导航栏
    TopBar{
        //自动占满布局分配的全部剩余宽度
        Layout.fillWidth: true
        //首选高度（期待高度）
        Layout.preferredHeight: 64
    }

    //筛选栏
    FilterBar{
        Layout.fillWidth: true
        Layout.preferredHeight: 58
    }

    //内容
    RowLayout{
        Layout.fillHeight: true
        Layout.fillWidth: true
        spacing: 0

        //左侧任务列表
        Rectangle{
            Layout.fillHeight: true
            Layout.minimumWidth: 500
            Layout.fillWidth: true
            color: "#e8edf5"

            TodoList{
                anchors.fill: parent
                anchors.margins: 18
            }
        }

        //分割线
        Rectangle{
            width: 1
            border.color: "#d8e0ec"
            Layout.fillHeight: true
        }

        //右侧任务详情
        Rectangle{
            Layout.fillHeight: true
            Layout.preferredWidth: 330
            Layout.fillWidth: true
            color: "#f6f8fb"

            DetailInfo{
                anchors.fill: parent
                anchors.margins: 22
            }
        }
    }

    //底部状态栏
    StatusBar {
        id: statusBar
        Layout.fillWidth: true
    }
    // Item {
    //     Layout.fillHeight: true
    // }
}
