import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick3D

Item {
    anchors.fill: parent

    property string viewMode: "image"

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // Sub-tabs
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 50
            color: "#11162a"

            RowLayout {
                anchors.fill: parent
                spacing: 0
                Repeater {
                    model: [
                        { id: "image", label: "🖼  Image" },
                        { id: "3d",    label: "🧊  3D" }
                    ]
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        color: viewMode === modelData.id ? "#1a2a4a" : "transparent"
                        Text {
                            anchors.centerIn: parent
                            text: modelData.label
                            color: viewMode === modelData.id ? "#4a90d9" : "#8899bb"
                            font.pixelSize: 15
                        }
                        MouseArea {
                            anchors.fill: parent
                            onClicked: viewMode = modelData.id
                        }
                    }
                }
            }
        }

        // Content
        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            // IMAGE TAB
            Rectangle {
                anchors.fill: parent
                visible: viewMode === "image"
                color: "#0d0f1a"

                Column {
                    anchors.centerIn: parent
                    spacing: 12
                    Text {
                        text: "معاينة سريعة (Image)"
                        color: "#c9d4f0"
                        font.pixelSize: 16
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                    Rectangle {
                        width: 260; height: 260
                        color: "#1a1f33"
                        radius: 12
                        anchors.horizontalCenter: parent.horizontalCenter
                        Text {
                            anchors.centerIn: parent
                            text: "ستظهر هنا صورة PNG\nمن الأداة الخارجية"
                            color: "#8899bb"
                            font.pixelSize: 14
                            horizontalAlignment: Text.AlignHCenter
                        }
                    }
                }
            }

            // 3D TAB
            Item {
                anchors.fill: parent
                visible: viewMode === "3d"

                View3D {
                    id: view3d
                    anchors.fill: parent
                    environment: SceneEnvironment {
                        clearColor: "#0d0f1a"
                        backgroundMode: SceneEnvironment.Color
                    }

                    PerspectiveCamera {
                        id: camera
                        position: Qt.vector3d(0, 150, 350)
                        eulerRotation.x: -20
                    }

                    DirectionalLight {
                        eulerRotation.x: -30
                        eulerRotation.y: 30
                    }

                    Model {
                        id: cube
                        source: "#Cube"
                        scale: Qt.vector3d(1.5, 1.5, 1.5)
                        materials: PrincipledMaterial {
                            baseColor: "#4a90d9"
                            roughness: 0.4
                            metalness: 0.1
                        }
                    }
                }

                // Drag to rotate
                property real lastX: 0
                property real lastY: 0
                property real rotY: 0
                property real rotX: -20

                MouseArea {
                    anchors.fill: parent
                    onPressed: (mouse) => { lastX = mouse.x; lastY = mouse.y }
                    onPositionChanged: (mouse) => {
                        var dx = mouse.x - lastX
                        var dy = mouse.y - lastY
                        rotY += dx * 0.5
                        rotX = Math.max(-89, Math.min(89, rotX - dy * 0.5))
                        cube.eulerRotation.y = rotY
                        camera.eulerRotation.x = rotX
                        lastX = mouse.x
                        lastY = mouse.y
                    }
                }

                Text {
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottomMargin: 12
                    text: "اسحب للتدوير"
                    color: "#8899bb"
                    font.pixelSize: 13
                }
            }
        }
    }
}
