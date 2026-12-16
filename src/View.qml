import QtQuick
import QtQuick.Layouts

Item {
    anchors.fill: parent
    ColumnLayout {
        anchors.centerIn: parent
        spacing: 16

        Text {
            text: "معرض المجسمات"
            color: "#ffffff"
            font.pixelSize: 22
            Layout.alignment: Qt.AlignHCenter
        }

        Rectangle {
            Layout.preferredWidth: 280
            Layout.preferredHeight: 280
            color: "#1a1f33"
            radius: 12
            Text {
                anchors.centerIn: parent
                text: "الصور ستظهر هنا"
                color: "#8899bb"
                font.pixelSize: 15
            }
        }
    }
}
