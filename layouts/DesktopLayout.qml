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

    Item {
        Layout.fillHeight: true
    }
}
