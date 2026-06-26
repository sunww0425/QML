import QtQuick 2.15
import QtQuick.Layouts
import QtQuick.Controls

//任务详细详细，垂直布局
Item {
    id: root

    Rectangle{
        anchors.fill: parent
        color: "#ffffff"
        border.color: "#d8e0ec"
        border.width: 1
    }

    ScrollView{
        id:scroll
        anchors.fill: parent
        anchors.margins: 22
        clip: true

        ColumnLayout{
            spacing: 16
            width: parent.width


        }
    }
}