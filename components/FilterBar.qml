/**
 * @file FilterBar.qml
 * @brief 筛选栏组件，用于筛选不同状态的任务
 */
import QtQuick 2.15
import QtQuick.Controls
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects 1.0
import "../style"

Rectangle{
    id: filterBar
    color: "#fbfdff"
    Layout.fillWidth: true
    Layout.preferredHeight: 58
    border.width: 1
    border.color: "#d8e0ec"

    //简单的水平排列
    RowLayout  {
        id: row
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: 20
        anchors.rightMargin: 20
        anchors.verticalCenter: parent.verticalCenter  // 垂直居中
        //spacing: 10

        //当前选中索引，用于统一管理选中状态
        property int currentIndex: 0

        // 按钮模型（文本 + 选中态标记）
        property var buttonModels: [
            {text:"全部"},
            {text:"进行中"},
            {text:"已完成"},
        ]

        Repeater{
            model:row.buttonModels

            Button {
                id: btn
                text: modelData.text
                flat: true
                height: 38
                Layout.preferredWidth: 100
                Layout.minimumWidth: 100
                font.pixelSize: 18

                checkable: true
                checked: index === row.currentIndex
                hoverEnabled: false      // 禁用悬停效果
                focusPolicy: Qt.NoFocus  // 禁用焦点效果


                background: Rectangle {
                    id:bg
                    anchors.fill: parent
                    radius: 24
                    border.color: btn.checked ? "#2563eb" : "transparent"
                    border.width: btn.checked ? 1 : 0
                    color: btn.checked ? "#E6F2FF" : "transparent"

                    // 确保所有状态下的颜色都是透明
                    states: [
                        State {
                            name: "checked"
                            when: btn.checked
                            PropertyChanges { target: bg; color: btn.checked ? "#E6F2FF" : "transparent" }
                        },
                        State {
                            name: "pressed"
                            when: btn.pressed
                            PropertyChanges { target: bg; color: btn.checked ? "#E6F2FF" : "transparent" }
                        },
                        State {
                            name: "hovered"
                            when: btn.hovered
                            PropertyChanges { target: bg; color: "transparent" }
                        }
                    ]
                }
                contentItem: Text {
                    text: btn.text
                    color: btn.checked ? "#2563eb" : "#667085"
                    font.pixelSize: 16
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }

                onClicked: {
                    //只更新currentIndex，不需要循环修改数组
                    row.currentIndex = index
                }
            }
        }

        Item {
            Layout.fillWidth: true
        }

        Row {
            spacing: 15
            Layout.alignment: Qt.AlignVCenter

            Label{
                text: "排序"
                font.pixelSize: 15
                color: "#667085"
                verticalAlignment: Text.AlignVCenter
                height: 38
            }

            ComboBox{
                id:sortComboBox
                Layout.alignment: Qt.AlignVCenter

                //模型数据
                model: ["最近创建", "最早创建", "优先级最高", "已完成在后"]
                //当前索引
                currentIndex: 0

                width: 140
                height: 38
                font.pixelSize: 15
                font.bold: false

                background: Rectangle{
                    border.color: "#D0D5DD"
                    border.width: 1
                    color: "white"
                    radius: 8

                    // 轻微阴影，增加立体感
                    layer.enabled: true
                    layer.effect: DropShadow{
                        transparentBorder: true//透明边界扩展（必开）
                        color: "#80000000"
                        radius: 8//模糊半径
                        samples: 16//采样精度（抗锯齿）
                    }
                }

                contentItem: Text {
                    text: sortComboBox.currentText
                    color: "#111827"
                    verticalAlignment: Text.AlignVCenter
                    leftPadding: 12
                    height: sortComboBox.height
                }

                //下拉箭头
                indicator: Text {
                    text: "\u25BC"
                    color: "#667085"
                    anchors.right: parent.right
                    anchors.rightMargin: 10
                    anchors.verticalCenter: parent.verticalCenter
                }

                //Qt6 中不要手动定义 popup 和 delegate！
                // ComboBox 会自动处理它们。手动定义会导致点击失效或显示异常
            }
        }
    }
}

