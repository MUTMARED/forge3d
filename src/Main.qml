import QtQuick
import QtQuick3D
import QtQuick.Controls

Window {
    width: 800
    height: 600
    visible: true
    title: "Forge3D"
    color: "#0d0f1a"

    // Splash screen
    Rectangle {
        id: splash
        anchors.fill: parent
        color: "#0d0f1a"
        z: 10
        opacity: 1
        Behavior on opacity { NumberAnimation { duration: 600 } }

        Column {
            anchors.centerIn: parent
            spacing: 24

            Image {
                source: "qrc:/qt/qml/Forge3D/assets/logo_with_name.png"
                width: 260
                height: 260
                anchors.horizontalCenter: parent.horizontalCenter
                fillMode: Image.PreserveAspectFit
                smooth: true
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

    // Main 3D scene
    View3D {
        anchors.fill: parent
        environment: SceneEnvironment {
            clearColor: "#0d0f1a"
            backgroundMode: SceneEnvironment.Color
        }
        PerspectiveCamera {
            position: Qt.vector3d(0, 200, 400)
            eulerRotation.x: -20
        }
        DirectionalLight {
            eulerRotation.x: -30
            eulerRotation.y: 30
        }
        Model {
            source: "#Cube"
            scale: Qt.vector3d(1.5, 1.5, 1.5)
            materials: PrincipledMaterial {
                baseColor: "#4a90d9"
                roughness: 0.4
                metalness: 0.1
            }
        }
    }

    Timer {
        interval: 2000
        running: true
        onTriggered: splash.opacity = 0
    }
}
