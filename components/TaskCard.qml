import QtQuick 2.15
import QtQuick.Controls
import QtQuick.Layouts

Rectangle{
    id: root

    //标题
    property string title
    //分类
    property string category
    //优先级
    property string priority
    //日期
    property string group
    //时间
    property string time
    //是否完成
    property bool isDone

    signal checkClicked()
    signal clicked()
    signal moreClicked()

    //默认参考高度，只作为默认基准，在布局、没指定 height 时生效，可被布局、anchors 覆盖
    implicitHeight: 72

    radius: 8
    color: "#fbfdff"
    border.color: "#d8e0ec"
    border.width: 1

    MouseArea{
        anchors.fill: parent
        onClicked: root.clicked()
    }

    RowLayout{
        anchors.fill: parent
        anchors.margins: 12
        //spacing: 12

        //勾选框
        CheckBox{
            id: checkbox
            checked: root.isDone
            onClicked: root.checkClicked()
            Layout.preferredWidth: 28
            Layout.preferredHeight: 28

            background:Rectangle{
                visible: false
            }

            indicator: Rectangle{
                anchors.fill: parent
                anchors.margins: 2
                width: 28
                height: 28
                radius: 14
                border.width: 1
                border.color: root.isDone ? "#d8e0ec" : "#d0d5dd"
                color: "transparent"

                Text {
                    text: "✔"
                    color: "green"
                    font.pixelSize: 20
                    font.bold: true
                    anchors.centerIn: parent
                    visible: checkbox.checked
                }
            }
        }

        //内容展示
        ColumnLayout{
            Layout.fillWidth: true
            spacing: 6

            Layout.alignment: Qt.AlignVCenter | Qt.AlignLeft

            Label{
                text: root.title
                font.pixelSize: 14
                font.bold: true
                color: root.isDone ? "#667085" : "#172033"
                elide: Text.ElideRight //文字超长时自动省略截断，不会文字溢出撑破布局,末尾省略
            }

            RowLayout{
                spacing: 8

                Rectangle{
                    Layout.preferredHeight: 25
                    Layout.minimumWidth: 80
                    border.color: "#f6f8fb"
                    border.width: 0.5
                    radius: 8
                    Label {
                        text: "分类：" + root.category
                        font.pixelSize: 10
                        color: "#667085"
                        anchors.centerIn: parent
                    }
                }

                Rectangle{
                    Layout.preferredHeight: 25
                    Layout.minimumWidth: 80
                    color: {
                        if (root.priority === "高") return "#feeceb"
                        if (root.priority === "低") return "#e8f7ee"
                        return "#fff4d6"
                    }
                    border.color: {
                        if (root.priority === "高") return "#dc2626"
                        if (root.priority === "低") return "#16a34a"
                        return "#d97706"
                    }
                    border.width: 0.5
                    radius: 8
                    Label {
                        text: "优先级：" + root.priority
                        font.pixelSize: 10
                        color: {
                            if (root.priority === "高") return "#dc2626"
                            if (root.priority === "低") return "#16a34a"
                            return "#d97706"
                        }
                        anchors.centerIn: parent
                    }
                }

                Rectangle{
                    Layout.preferredHeight: 25
                    Layout.minimumWidth: 80
                    color: "#f6f8fb"
                    border.width: 0.5
                    radius: 8
                    Label {
                        text: "日期：" + root.group
                        font.pixelSize: 10
                        color: "#667085"
                        anchors.centerIn: parent
                    }
                }

                Rectangle {
                    Layout.preferredHeight: 25
                    Layout.minimumWidth: 50
                    color: "#f6f8fb"
                    border.width: 0.5
                    border.color: "#f6f8fb"
                    radius: 8

                    Label {
                        text: root.time
                        font.pixelSize: 10
                        color: "#667085"
                        padding: 4
                        anchors.centerIn: parent
                    }
                }
            }
        }

        Item{
            Layout.fillWidth: true
        }

        // ...更多按钮
        ToolButton {
            text: "⋯"
            font.pixelSize: 20
            onClicked: root.moreClicked()

            background: Rectangle {
                anchors.centerIn: parent
                width: 34
                height: 34
                color: "#f6f8fb"
                radius: 8
                border.width: 1
            }
        }
    }
}