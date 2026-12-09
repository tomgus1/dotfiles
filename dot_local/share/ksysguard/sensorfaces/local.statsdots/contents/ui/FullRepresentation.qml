/*
    "Stats Dots" popup — a combined dashboard (CPU, RAM, SSD, Network),
    shown whichever top-bar readout is clicked, like the macOS Stats app's
    combined mode. Uses KDE's sensor and chart modules
    (org.kde.ksysguard.sensors, org.kde.quickcharts).
*/

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2

import org.kde.kirigami as Kirigami
import org.kde.ksysguard.sensors as Sensors
import org.kde.ksysguard.faces as Faces
import org.kde.quickcharts as Charts

Faces.SensorFace {
    id: root

    // Fedora btrfs volume on the internal SSD
    readonly property string diskPrefix: "disk/ad19c283-e19a-4446-a1d5-96f41bb92dc6/"
    readonly property int rate: 2000          // popup refresh (ms)
    readonly property int historyPoints: 60   // ~2 minutes of graph
    readonly property color upColor: "#ed4f4f"
    readonly property color downColor: "#409cff"
    readonly property color accent: Kirigami.Theme.highlightColor

    Layout.minimumWidth: Kirigami.Units.gridUnit * 16
    Layout.preferredWidth: Kirigami.Units.gridUnit * 18
    Layout.minimumHeight: col.implicitHeight + Kirigami.Units.largeSpacing * 2
    Layout.preferredHeight: col.implicitHeight + Kirigami.Units.largeSpacing * 2

    // ---------- building blocks ----------
    component Val: Sensors.Sensor {
        updateRateLimit: root.rate
    }

    component Header: RowLayout {
        id: hdr
        property string title
        property string value
        Layout.fillWidth: true
        Layout.topMargin: Kirigami.Units.smallSpacing
        Kirigami.Heading { level: 4; text: hdr.title; Layout.fillWidth: true }
        Kirigami.Heading { level: 4; text: hdr.value }
    }

    component Detail: RowLayout {
        id: det
        property string label
        property string value
        property color dot: "transparent"
        Layout.fillWidth: true
        spacing: Kirigami.Units.smallSpacing
        Rectangle {
            visible: det.dot.a > 0
            Layout.preferredWidth: Math.round(Kirigami.Units.gridUnit * 0.45)
            Layout.preferredHeight: Layout.preferredWidth
            Layout.alignment: Qt.AlignVCenter
            radius: width / 2
            color: det.dot
        }
        QQC2.Label { text: det.label; opacity: 0.7; Layout.fillWidth: true }
        QQC2.Label { text: det.value }
    }

    component Spark: Charts.LineChart {
        id: spark
        property real valueA: 0
        property real valueB: 0
        property bool two: false
        property bool percent: true
        property color colorA: root.accent
        property color colorB: root.accent

        Layout.fillWidth: true
        Layout.preferredHeight: Kirigami.Units.gridUnit * 2.5
        // newest sample on the right, history scrolls right-to-left
        direction: Charts.XYChart.ZeroAtEnd
        smooth: true
        fillOpacity: 0.25
        lineWidth: 1.5

        yRange {
            from: 0
            to: 100
            automatic: !spark.percent
        }
        colorSource: Charts.ArraySource { array: spark.two ? [spark.colorA, spark.colorB] : [spark.colorA] }
        valueSources: spark.two ? [histA, histB] : [histA]

        Charts.HistoryProxySource {
            id: histA
            source: Charts.SingleValueSource { value: spark.valueA }
            interval: root.rate
            maximumHistory: root.historyPoints
            fillMode: Charts.HistoryProxySource.FillFromStart
        }
        Charts.HistoryProxySource {
            id: histB
            source: Charts.SingleValueSource { value: spark.valueB }
            interval: root.rate
            maximumHistory: root.historyPoints
            fillMode: Charts.HistoryProxySource.FillFromStart
        }
    }

    // ---------- sensors ----------
    Val { id: cpu;       sensorId: "cpu/all/usage" }
    Val { id: cpuUser;   sensorId: "cpu/all/user" }
    Val { id: cpuSys;    sensorId: "cpu/all/system" }
    Val { id: cpuFreq;   sensorId: "cpu/all/averageFrequency" }
    Val { id: cpuTemp;   sensorId: "cpu/all/averageTemperature" }
    Val { id: gpu;       sensorId: "gpu/all/usage" }
    Val { id: gpuTemp;   sensorId: "gpu/gpu0/temperature" }

    Val { id: ramPct;    sensorId: "memory/physical/usedPercent" }
    Val { id: ramUsed;   sensorId: "memory/physical/used" }
    Val { id: ramTotal;  sensorId: "memory/physical/total" }
    Val { id: ramApp;    sensorId: "memory/physical/application" }
    Val { id: ramCache;  sensorId: "memory/physical/cache" }
    Val { id: swapUsed;  sensorId: "memory/swap/used" }
    Val { id: swapTotal; sensorId: "memory/swap/total" }

    Val { id: diskPct;   sensorId: root.diskPrefix + "usedPercent" }
    Val { id: diskUsed;  sensorId: root.diskPrefix + "used" }
    Val { id: diskFree;  sensorId: root.diskPrefix + "free" }
    Val { id: diskTotal; sensorId: root.diskPrefix + "total" }

    Val { id: netUp;     sensorId: "network/all/upload" }
    Val { id: netDown;   sensorId: "network/all/download" }
    Val { id: netUpTot;  sensorId: "network/all/totalUpload" }
    Val { id: netDownTot; sensorId: "network/all/totalDownload" }

    // ---------- layout ----------
    contentItem: ColumnLayout {
        id: col
        spacing: Kirigami.Units.smallSpacing

        // CPU
        Header { title: "CPU"; value: cpu.formattedValue }
        Spark { valueA: cpu.value }
        Detail { label: "User"; value: cpuUser.formattedValue }
        Detail { label: "System"; value: cpuSys.formattedValue }
        Detail { label: "Frequency"; value: cpuFreq.formattedValue }
        Detail { label: "Temperature"; value: cpuTemp.formattedValue }
        Detail { label: "GPU"; value: gpu.formattedValue + "  ·  " + gpuTemp.formattedValue }

        Kirigami.Separator { Layout.fillWidth: true; Layout.topMargin: Kirigami.Units.smallSpacing }

        // RAM
        Header { title: "RAM"; value: ramPct.formattedValue }
        Spark { valueA: ramPct.value }
        Detail { label: "Used"; value: ramUsed.formattedValue + " of " + ramTotal.formattedValue }
        Detail { label: "Apps"; value: ramApp.formattedValue }
        Detail { label: "Cache"; value: ramCache.formattedValue }
        Detail { label: "Swap"; value: swapUsed.formattedValue + " of " + swapTotal.formattedValue }

        Kirigami.Separator { Layout.fillWidth: true; Layout.topMargin: Kirigami.Units.smallSpacing }

        // SSD
        Header { title: "SSD"; value: diskPct.formattedValue }
        QQC2.ProgressBar { Layout.fillWidth: true; from: 0; to: 100; value: diskPct.value }
        Detail { label: "Used"; value: diskUsed.formattedValue }
        Detail { label: "Free"; value: diskFree.formattedValue }
        Detail { label: "Total"; value: diskTotal.formattedValue }

        Kirigami.Separator { Layout.fillWidth: true; Layout.topMargin: Kirigami.Units.smallSpacing }

        // Network
        Header { title: "Network"; value: "" }
        Spark {
            two: true
            percent: false
            valueA: netUp.value
            valueB: netDown.value
            colorA: root.upColor
            colorB: root.downColor
        }
        Detail { label: "Upload"; value: netUp.formattedValue; dot: root.upColor }
        Detail { label: "Download"; value: netDown.formattedValue; dot: root.downColor }
        Detail { label: "Total uploaded"; value: netUpTot.formattedValue }
        Detail { label: "Total downloaded"; value: netDownTot.formattedValue }
    }
}
