import QtQuick
import QtQuick.Layouts

Item {
    anchors.fill: parent
    ColumnLayout {
        anchors.centerIn: parent
        spacing: 16

        Text {
            text: "تواصل معي"
            color: "#ffffff"
            font.pixelSize: 22
            font.bold: true
            Layout.alignment: Qt.AlignHCenter
        }

        Text {
            text: "baraka.abuiriban@gmail.com"
            color: "#4a90d9"
            font.pixelSize: 16
            Layout.alignment: Qt.AlignHCenter
        }

        Text {
            text: "لأي اقتراحات أو تعديلات على التطبيق"
            color: "#8899bb"
            font.pixelSize: 14
            Layout.alignment: Qt.AlignHCenter
        }
    }
}
