/*
    "Stats Dots" — compact sensor face in the style of the macOS Stats app.
    Based on KDE's Text Only face (LGPL-2.0-or-later, © Marco Martin,
    David Edmundson, Arjen Hiemstra).

    In a horizontal panel, everything uses two small stacked lines:
    - Sensor with a label (e.g. "CPU"): label on top, value underneath
    - Sensors with a blank label (" "): coloured dot + value, one per line
    Values get a fixed-width slot so the panel doesn't jitter.
*/

import QtQuick
import QtQuick.Layouts

import org.kde.kirigami as Kirigami
import org.kde.ksysguard.sensors as Sensors
import org.kde.ksysguard.faces as Faces

Faces.CompactSensorFace {
    id: root

    readonly property var sensorIds: root.controller.highPrioritySensorIds
    readonly property int sensorCount: sensorIds.length

    // Two lines fit in the bar; size the font from half the panel height
    readonly property real lineHeight: horizontalFormFactor ? height / 2 : Kirigami.Units.gridUnit
    readonly property font smallFont: Qt.font({
        family: Kirigami.Theme.defaultFont.family,
        pixelSize: Math.max(7, Math.floor(lineHeight * 0.88))
    })

    function labelFor(id) { return (root.controller.sensorLabels[id] || "").trim() }
    readonly property bool labelled: sensorCount === 1 && labelFor(sensorIds[0]).length > 0

    // leading gap so neighbouring monitors don't run together
    readonly property real gap: Kirigami.Units.largeSpacing
    Layout.minimumWidth: horizontalFormFactor ? content.implicitWidth + gap : defaultMinimumSize
    Layout.preferredWidth: horizontalFormFactor ? content.implicitWidth + gap : -1
    Layout.maximumWidth: horizontalFormFactor ? content.implicitWidth + gap : -1
    Layout.minimumHeight: verticalFormFactor ? content.implicitHeight : defaultMinimumSize

    FontMetrics { id: fm; font: root.smallFont }
    TextMetrics { id: widestPercent; font: root.smallFont; text: "100.0%" }
    TextMetrics { id: widestRate; font: root.smallFont; text: "999.9 KiB/s" }

    contentItem: Item {
        ColumnLayout {
            id: content
            anchors.verticalCenter: parent.verticalCenter
            anchors.right: parent.right
            spacing: 0

            // ---- Labelled: "CPU" over "12%" ----
            Text {
                visible: root.labelled
                text: root.labelled ? root.labelFor(root.sensorIds[0]) : ""
                font: root.smallFont
                color: Kirigami.Theme.textColor
                opacity: 0.6
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                Layout.fillWidth: true
                Layout.preferredHeight: root.lineHeight
            }
            Text {
                visible: root.labelled
                text: root.labelled ? labelledSensor.formattedValue : ""
                font: root.smallFont
                color: Kirigami.Theme.textColor
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                Layout.preferredWidth: Math.ceil(widestPercent.advanceWidth)
                Layout.preferredHeight: root.lineHeight

                Sensors.Sensor {
                    id: labelledSensor
                    sensorId: root.labelled ? root.sensorIds[0] : ""
                    updateRateLimit: root.controller.updateRateLimit
                }
            }

            // ---- Dotted: one "● value" line per sensor ----
            Repeater {
                model: root.labelled ? [] : root.sensorIds

                RowLayout {
                    id: entry
                    spacing: Kirigami.Units.smallSpacing
                    Layout.preferredHeight: root.lineHeight

                    readonly property bool isRate: sensor.formattedValue.indexOf("/s") !== -1

                    Rectangle {
                        Layout.preferredWidth: Math.max(5, Math.round(fm.ascent * 0.8))
                        Layout.preferredHeight: Layout.preferredWidth
                        Layout.alignment: Qt.AlignVCenter
                        radius: width / 2
                        color: root.colorSource.map[modelData] || Kirigami.Theme.textColor
                    }

                    Text {
                        text: sensor.formattedValue
                        font: root.smallFont
                        color: Kirigami.Theme.textColor
                        horizontalAlignment: Text.AlignLeft
                        Layout.preferredWidth: Math.ceil((entry.isRate ? widestRate : widestPercent).advanceWidth)
                        Layout.alignment: Qt.AlignVCenter
                    }

                    Sensors.Sensor {
                        id: sensor
                        sensorId: modelData
                        updateRateLimit: root.controller.updateRateLimit
                    }
                }
            }
        }
    }
}
