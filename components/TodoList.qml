import QtQuick 2.15
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id:root

    //暴露属性
    property var selectTask: null

    ListModel{
        id: taskModel

        ListElement {
            title: "学习 QML ListView"
            category: "学习"
            priority: "高"
            time: "09:30"
            isDone: false
            group: "今天"
        }
        ListElement {
            title: "设计手机详情页"
            category: "UI"
            priority: "低"
            time: "14:00"
            isDone: false
            group: "明天"
        }
        ListElement {
            title: "保存到 JSON"
            category: "编程"
            priority: "中"
            time: "15:30"
            isDone: false
            group: "以后"
        }
    }

    ListView{
        id:listView
        anchors.fill: parent
        model: taskModel //绑定数据源
        spacing: 12
        //剪裁，防止超出父对象控件，列表滚动时，超出可视区域的条目会被裁剪隐藏，是滚动列表的标配，防止内容溢出面板边界
        clip: true

        //分组
        section{
            property: "group" //按照model里的group字段分组：今天、明天、以后
            delegate: RowLayout{
                width: parent.width
                height: 36

                Label{
                    text: section
                    font.bold: true
                    font.pixelSize: 15
                    color: "#172033"
                }

                Item {
                    Layout.fillWidth: true
                }

                Label{
                    text:listView.count +"个"
                    font.pixelSize: 11
                    color: "#667085"
                }
            }
        }

        delegate: TaskCard{
            width: listView.width
            title: model.title
            category: model.category
            priority: model.priority
            group: model.group
            time: model.time
            isDone: model.isDone
        }
    }
}
