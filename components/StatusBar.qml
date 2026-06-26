import QtQuick 2.15
import QtQuick.Controls
import QtQuick.Layouts

RowLayout{
    id:statusBar
    //任务总数
    property int n_total: 6
    //已完成数
    property int n_done: 5

    Layout.fillWidth: true
    height: 42
    Layout.leftMargin: 20

    Rectangle{
        anchors.fill: parent
        color: "#ffffff"
        border.width: 1
        border.color: "#d8e0ec"

        Label{
            text: "共 %1 个任务，已完成 %2 个，进行中 %3 个".arg(statusBar.n_total).arg(statusBar.n_done).arg(statusBar.n_total - statusBar.n_done)
            font.pixelSize: 12
            color: "#667085"
            //Layout.leftMargin: 20
            anchors.verticalCenter: parent.verticalCenter
        }
    }


}
