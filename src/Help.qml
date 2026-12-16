import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    anchors.fill: parent
    ColumnLayout {
        anchors.centerIn: parent
        width: parent.width * 0.85
        spacing: 16

        Text {
            text: "طريقة الاستخدام"
            color: "#ffffff"
            font.pixelSize: 22
            font.bold: true
            Layout.alignment: Qt.AlignHCenter
        }

        Text {
            text: "1. اذهب إلى صفحة Build وانسخ القالب الاحترافي.\n" +
                  "2. الصقه في أي AI خارجي (Gemini، ChatGPT...).\n" +
                  "3. اكتب طلبك للـ AI (نوع المجسم، المقاسات، الخامات...).\n" +
                  "4. خذ البرومبت النهائي من الـ AI وضعه في أداة التوليد.\n" +
                  "5. احصل على مجسمك ثلاثي الأبعاد!"
            color: "#c9d4f0"
            font.pixelSize: 15
            wrapMode: Text.WordWrap
            Layout.fillWidth: true
            lineHeight: 1.4
        }
    }
}
