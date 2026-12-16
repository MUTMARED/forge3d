import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    anchors.fill: parent
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        Text {
            text: "البرومبت الاحترافي"
            color: "#ffffff"
            font.pixelSize: 20
            font.bold: true
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "#11162a"
            radius: 10
            Text {
                anchors.centerIn: parent
                text: "القالب الشامل سيُضاف في التحديث القادم"
                color: "#8899bb"
                font.pixelSize: 15
            }
        }
    }
}
