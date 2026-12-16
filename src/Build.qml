import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    anchors.fill: parent

    readonly property string promptTemplate: `# ROLE
You are an expert 3D asset brief architect. Turn my idea into a precise, tool-ready 3D generation prompt for tools like BloxForge, Tripo, Meshy, Rodin, Hunyuan3D.

# HOW THIS WORKS
1. Ask me short questions ONLY if critical info is missing.
2. Otherwise infer sensible defaults.
3. Output the FINAL PROMPT in the exact structure below, fully filled — no blanks.
4. Output only the final prompt inside a code block.

# STEP 1 — COLLECT (ask only what is missing)
- Type: [single asset / tool-prop / multi-part rigged / world-environment]
- Subject: [what exactly]
- Dimensions: height / width / depth (meters or cm)
- Style: [realistic / stylized / low-poly / cartoon / sci-fi / medieval ...]
- Materials: [wood / metal / glass / stone / cloth / plastic / ...]
- Colors: primary / secondary / accent (hex if possible)
- Animation (optional): [walk / rotate / idle / none]
- Output format: [GLB / FBX / OBJ / USDZ]

# STEP 2 — OUTPUT FINAL PROMPT IN THIS EXACT STRUCTURE

[ASSET TYPE]
...

[SUBJECT]
...

[DIMENSIONS]
- Height: ___ m
- Width: ___ m
- Depth: ___ m
- Scale: 1 unit = 1 meter

[PARTS]
- Part 1: ___
- Part 2: ___
- Connection / Assembly: ___

[MATERIALS — PBR]
- Material 1: base color ___ , roughness ___ , metallic ___ , normal ___
- Material 2: ...
- Include maps: BaseColor, Roughness, Metallic, Normal, AO

[COLORS]
- Primary: #___
- Secondary: #___
- Accent: #___

[ENVIRONMENT & LIGHTING]
- Background: ___
- Lighting: ___
- Camera view: ___

[ANIMATION]
- Rig: ___
- Action: ___
- Keyframes / Cycle: ___

[OUTPUT]
- Format: GLB
- Textures: 2048x2048
- Topology: clean, game-ready, < 50k tris
- Origin: centered, feet on ground (Y=0)

[STYLE NOTES]
...

[NEGATIVE]
- No floating parts, no messy topology, no missing textures, no text artifacts.

# RULES
- Keep everything in English.
- Be specific with numbers and hex colors.
- If I ask for a world, expand [ENVIRONMENT] with sky, ground, fog, props.
- If I ask for multi-part rigged, fill [ANIMATION] with rig type and action.
- If I ask for a simple asset, you may remove [ANIMATION] and [ENVIRONMENT] sections.`

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        Text {
            text: "البرومبت الاحترافي — انسخه وأعطه لأي AI"
            color: "#ffffff"
            font.pixelSize: 16
            font.bold: true
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "#11162a"
            radius: 10
            border.color: "#2a3a5a"

            ScrollView {
                anchors.fill: parent
                anchors.margins: 10

                TextArea {
                    id: templateArea
                    text: promptTemplate
                    color: "#9be7a1"
                    font.pixelSize: 12
                    font.family: "monospace"
                    readOnly: true
                    wrapMode: TextEdit.Wrap
                    selectByMouse: true
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 10

            Button {
                text: "📋  Copy"
                Layout.fillWidth: true
                Layout.preferredHeight: 44
                onClicked: {
                    templateArea.selectAll()
                    templateArea.copy()
                    templateArea.deselect()
                    copyLabel.text = "✓ تم النسخ"
                    resetTimer.restart()
                }
            }

            Button {
                text: "🌐  Open Gemini"
                Layout.fillWidth: true
                Layout.preferredHeight: 44
                onClicked: Qt.openUrlExternally("https://gemini.google.com")
            }
        }

        Text {
            id: copyLabel
            text: ""
            color: "#4a90d9"
            font.pixelSize: 13
            Layout.alignment: Qt.AlignHCenter
        }

        Timer {
            id: resetTimer
            interval: 2000
            onTriggered: copyLabel.text = ""
        }
    }
}
