import QtQuick 2.15
import QtQuick.Controls
import QtQuick.Layouts
import "../style"
/**
 * @file TopBar.qml
 * @brief 顶部导航栏组件，显示应用标题和搜索框、操作按钮
 */

//标题-----------------------------搜索框-任务添加按钮

//水平布局
RowLayout{

       Item {
              Layout.preferredWidth: 10
       }
       spacing: 15

       //垂直布局
       ColumnLayout{
              anchors.leftMargin: 50
              spacing: 2
              Text {
                     text: qsTr("MyNextTodo")
                     font.pixelSize: 20
                     font.weight: 780
                     color: "black"
              }
              Text {
                     text: qsTr("响应式任务管理")
                     font.pixelSize: 12
                     color: "#667085"
              }
       }

       //添加一个弹簧，将其他控件挤到右边
       //用空白 Item + Layout.fillWidth: true 实现弹性弹簧
       Item {
              Layout.fillWidth: true
       }

       //搜索框
       TextField {
              id: searchBox
              color: "#172033"
              placeholderText: "搜索任务..."
              placeholderTextColor: "#94a3b8"
              Layout.fillWidth: true
              Layout.maximumWidth: 250
              Layout.preferredWidth: 250
              Layout.preferredHeight: 38
              font.pixelSize: 20

              // ✅ 关键：垂直对齐方式
              verticalAlignment: Text.AlignVCenter

              // 输入框边框背景
              background: Item {
                     // 外层阴影底层矩形
                     Rectangle {
                            anchors.fill: parent
                            anchors.margins: -3  // 向外扩大3px，形成外围边距
                            radius: 12
                            color: "#2563eb33"   // 半透明蓝色
                     }
                     // 内层本体输入框
                     Rectangle {
                            anchors.fill: parent
                            radius: 8
                            border.color: searchBox.activeFocus ? "#2563eb" : "#d8e0ec"
                            border.width: 1
                            color: "#f6f8fb"
                     }
              }
       }

       //任务添加按钮
       Button{
              text: "+"
              visible: true
              flat: true  // 关键行：扁平化，关闭系统hover默认高亮外圈
              focusPolicy: Qt.NoFocus // 禁止按钮获取焦点，从根源杜绝焦点样式
              background: null
              Layout.preferredHeight: 40
              Layout.preferredWidth: 40
              Rectangle{
                     anchors.fill: parent
                     color: "#2563eb"
                     radius: 20
              }

              //按钮内部文字显示的载体
              contentItem:Text {
                     text: parent.text
                     font.pixelSize: 20
                     font.bold: true
                     color: "#ffffff"
                     horizontalAlignment: Text.AlignHCenter
                     verticalAlignment: Text.AlignVCenter
              }

              // 悬停效果
              HoverHandler {
                     cursorShape: Qt.PointingHandCursor
              }
       }

       Item {
              Layout.preferredWidth: 10
       }
}
