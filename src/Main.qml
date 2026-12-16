import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Window {
    id: root
    width: 800
    height: 600
    visible: true
    title: "Forge3D"
    color: "#0d0f1a"

    property string currentTab: "home"
    property string currentDrawer: ""
    property int rating: 0

    // Splash
    Rectangle {
        id: splash
        anchors.fill: parent
        color: "#0d0f1a"
        z: 100
        visible: opacity > 0
        opacity: 1
        Behavior on opacity { NumberAnimation { duration: 600 } }
        Column {
            anchors.centerIn: parent
            spacing: 16
            Image {
                source: "qrc:/qt/qml/Forge3D/assets/logo_with_name.png"
                width: 240; height: 240
                anchors.horizontalCenter: parent.horizontalCenter
                fillMode: Image.PreserveAspectFit
            }
            Text {
                text: "3D Model Studio"
                color: "#8899bb"
                font.pixelSize: 18
                anchors.horizontalCenter: parent.horizontalCenter
                letterSpacing: 2
            }
        }
    }
    Timer {
        interval: 2000; running: true
        onTriggered: splash.opacity = 0
    }

    // Main Layout
    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // Top Bar
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 56
            color: "#11162a"

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 12
                anchors.rightMargin: 12

                Text {
                    text: "Forge3D"
                    color: "#ffffff"
                    font.pixelSize: 18
                    font.bold: true
                    Layout.alignment: Qt.AlignVCenter
                }

                Item { Layout.fillWidth: true }

                // Hamburger Menu (3 lines)
                Rectangle {
                    Layout.preferredWidth: 40
                    Layout.preferredHeight: 40
                    color: "transparent"
                    Column {
                        anchors.centerIn: parent
                        spacing: 5
                        Repeater {
                            model: 3
                            Rectangle { width: 22; height: 2.5; color: "#c9d4f0" }
                        }
                    }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: menuPopup.open()
                    }
                }
            }
        }

        // Content area
        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            Loader {
                anchors.fill: parent
                sourceComponent: {
                    if (root.currentDrawer === "help") return helpComp
                    if (root.currentDrawer === "rating") return ratingComp
                    if (root.currentDrawer === "contact") return contactComp
                    switch(root.currentTab) {
                        case "home": return homeComp
                        case "build": return buildComp
                        case "view": return viewComp
                        case "recents": return recentsComp
                        default: return homeComp
                    }
                }
            }
        }

        // Bottom Tab Bar
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 62
            color: "#11162a"
            RowLayout {
                anchors.fill: parent
                spacing: 0
                Repeater {
                    model: [
                        { id: "home", label: "الرئيسية", icon: "🏠" },
                        { id: "build", label: "Build", icon: "✏️" },
                        { id: "view", label: "View", icon: "👁" },
                        { id: "recents", label: "Recents", icon: "📁" }
                    ]
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        color: (root.currentTab === modelData.id && root.currentDrawer === "") ? "#1a2a4a" : "transparent"
                        Column {
                            anchors.centerIn: parent
                            spacing: 4
                            Text { text: modelData.icon; font.pixelSize: 18; anchors.horizontalCenter: parent.horizontalCenter }
                            Text {
                                text: modelData.label
                                color: (root.currentTab === modelData.id && root.currentDrawer === "") ? "#4a90d9" : "#8899bb"
                                font.pixelSize: 11
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                        }
                        MouseArea {
                            anchors.fill: parent
                            onClicked: { root.currentTab = modelData.id; root.currentDrawer = "" }
                        }
                    }
                }
            }
        }
    }

    // Popup Menu
    Popup {
        id: menuPopup
        x: root.width - width - 12
        y: 60
        width: 180
        padding: 8
        background: Rectangle { color: "#1a1f33"; radius: 8; border.color: "#2a3a5a" }
        contentItem: Column {
            spacing: 4
            Repeater {
                model: [
                    { id: "help", label: "❓  المساعدة" },
                    { id: "rating", label: "⭐  التقييم" },
                    { id: "contact", label: "📧  تواصل معي" }
                ]
                Rectangle {
                    width: menuPopup.width - 16
                    height: 40
                    radius: 6
                    color: menuHover.containsMouse ? "#2a3a5a" : "transparent"
                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: 10
                        text: modelData.label
                        color: "#c9d4f0"
                        font.pixelSize: 15
                    }
                    MouseArea {
                        id: menuHover
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            root.currentDrawer = modelData.id
                            menuPopup.close()
                        }
                    }
                }
            }
        }
    }

    Component { id: homeComp; Home { } }
    Component { id: buildComp; Build { } }
    Component { id: viewComp; View { } }
    Component { id: recentsComp; Recents { } }
    Component { id: helpComp; Help { } }
    Component { id: ratingComp; Rating { } }
    Component { id: contactComp; Contact { } }
}
