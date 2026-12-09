// A thin, faint divider line, like the separators in the macOS dock.
// Runs across the panel's thickness; adds a little space either side.
// The line is snapped to exactly one physical pixel, so every divider looks
// the same at fractional scales (e.g. 1.5x) instead of some blurring to 2px.
import QtQuick
import QtQuick.Window
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: root

    readonly property bool vertical: Plasmoid.formFactor === PlasmaCore.Types.Vertical
    readonly property int gap: Kirigami.Units.largeSpacing * 2   // space taken along the panel

    Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground
    preferredRepresentation: fullRepresentation

    Layout.minimumWidth: vertical ? -1 : gap
    Layout.preferredWidth: vertical ? -1 : gap
    Layout.maximumWidth: vertical ? -1 : gap
    Layout.minimumHeight: vertical ? gap : -1
    Layout.preferredHeight: vertical ? gap : -1
    Layout.maximumHeight: vertical ? gap : -1

    fullRepresentation: Item {
        id: area
        readonly property real dpr: Screen.devicePixelRatio || 1
        readonly property real hairline: 1 / dpr                       // one physical pixel

        // Where this item sits in the window, so the line can be placed on the
        // screen's real pixel grid (local rounding isn't enough at 1.5x: the panel
        // itself can sit on a half pixel, which made one divider 2px and another vanish).
        property real offX: 0
        property real offY: 0
        function updateOffset() {
            const p = area.mapToItem(null, 0, 0)
            offX = p.x; offY = p.y
        }
        // Start of the physical pixel containing the middle of the area, in local coords
        function pixelStart(off, size) { return Math.floor((off + size / 2) * dpr) / dpr - off }

        Component.onCompleted: Qt.callLater(updateOffset)
        onWidthChanged: Qt.callLater(updateOffset)
        onHeightChanged: Qt.callLater(updateOffset)
        Timer { interval: 2000; running: true; repeat: true; onTriggered: area.updateOffset() }

        Rectangle {
            antialiasing: false
            color: Kirigami.Theme.textColor
            opacity: 0.22
            readonly property real length: Math.round((root.vertical ? area.width : area.height) * 0.55 * area.dpr) / area.dpr
            width: root.vertical ? length : area.hairline
            height: root.vertical ? area.hairline : length
            x: root.vertical ? Math.round((area.width - length) / 2 * area.dpr) / area.dpr : area.pixelStart(area.offX, area.width)
            y: root.vertical ? area.pixelStart(area.offY, area.height) : Math.round((area.height - length) / 2 * area.dpr) / area.dpr
        }
    }
}
