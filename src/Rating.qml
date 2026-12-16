import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    anchors.fill: parent
    ColumnLayout {
        anchors.centerIn: parent
        spacing: 20

        Text {
            text: "قيّم التطبيق"
            color: "#ffffff"
            font.pixelSize: 22
            font.bold: true
            Layout.alignment: Qt.AlignHCenter
        }

        RowLayout {
            spacing: 10
            Layout.alignment: Qt.AlignHCenter
            Repeater {
                model: 5
                Text {
                    text: "★"
                    font.pixelSize: 36
                    color: index < root.rating ? "#ffd166" : "#444a66"
                    MouseArea {
                        anchors.fill: parent
                        onClicked: root.rating = index + 1
                    }
                }
            }
        }
    }
}
