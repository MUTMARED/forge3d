import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    anchors.fill: parent

    ColumnLayout {
        anchors.centerIn: parent
        width: parent.width * 0.9
        spacing: 20

        Image {
            source: "qrc:/qt/qml/Forge3D/assets/logo_banner.png"
            Layout.preferredWidth: parent.width
            Layout.preferredHeight: 140
            fillMode: Image.PreserveAspectFit
            smooth: true
        }

        Text {
            text: "Forge3D — أداة لبناء البرومبتات الاحترافية وتوليد مجسمات ثلاثية الأبعاد."
            color: "#c9d4f0"
            font.pixelSize: 15
            wrapMode: Text.WordWrap
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
        }

        Button {
            text: "ابدأ الآن"
            Layout.preferredWidth: 180
            Layout.alignment: Qt.AlignHCenter
            onClicked: root.currentTab = "build"
        }
    }
}
