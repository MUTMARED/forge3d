import QtQuick
import QtQuick.Layouts

Item {
    anchors.fill: parent
    ColumnLayout {
        anchors.centerIn: parent
        spacing: 16

        Text {
            text: "المشاريع الأخيرة"
            color: "#ffffff"
            font.pixelSize: 22
            Layout.alignment: Qt.AlignHCenter
        }

        Rectangle {
            Layout.preferredWidth: 320
            Layout.preferredHeight: 180
            color: "#1a1f33"
            radius: 12
            Text {
                anchors.centerIn: parent
                text: "لا توجد مشاريع بعد"
                color: "#8899bb"
                font.pixelSize: 15
            }
        }
    }
}
