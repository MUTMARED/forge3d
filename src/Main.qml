import QtQuick
import QtQuick3D

Window {
    width: 800
    height: 600
    visible: true
    title: "Forge3D"

    View3D {
        anchors.fill: parent
        environment: SceneEnvironment {
            clearColor: "#222222"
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
}
