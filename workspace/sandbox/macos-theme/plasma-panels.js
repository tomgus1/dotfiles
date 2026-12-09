// Rebuilds the macOS-style top bar and right-hand dock.
// Run via apply-panels.sh (which prepends CLOCK_FONT_SIZE and fixes up the tray).
// WARNING: removes every existing panel first.

panels().forEach(function (p) { p.remove(); });

function cfg(w, group, values) {
    w.currentConfigGroup = [group];
    for (var k in values) w.writeConfig(k, values[k]);
}

// ---------------------------------------------------------------- top bar
var top = new Panel;
top.location = "top";
top.height = 32;
top.floating = false;
top.opacity = "translucent";

// Apple-style system menu with the Fedora logo. Fedora's qdbus is qdbus-qt6,
// and Force Quit uses KWin's kill-window (xkill doesn't work on Wayland).
var kpple = top.addWidget("com.github.chrtall.kppleMenu");
var kppleCfg = {
    icon: "fedora-logo-icon",
    forceQuitSettings: "qdbus-qt6 org.kde.KWin /KWin org.kde.KWin.killWindow",
    restartSettings: "qdbus-qt6 org.kde.LogoutPrompt /LogoutPrompt promptReboot",
    shutDownSettings: "qdbus-qt6 org.kde.LogoutPrompt /LogoutPrompt promptShutDown",
    lockScreenSettings: "qdbus-qt6 org.freedesktop.ScreenSaver /ScreenSaver Lock",
    logOutSettings: "qdbus-qt6 org.kde.LogoutPrompt /LogoutPrompt promptLogout"
};
cfg(kpple, "General", kppleCfg);
cfg(kpple, "Advanced", kppleCfg);

// App launcher
cfg(top.addWidget("org.kde.plasma.kickoff"), "General", { icon: "view-app-grid-symbolic" });

// Bold name of the active app ("Desktop" when nothing is focused)
var title = top.addWidget("com.github.antroids.application-title-bar");
var titleCfg = {
    widgetElements: "windowTitle",
    overrideElementsMaximized: false,
    windowTitleSource: 0,
    windowTitleFontBold: true,
    windowTitleFontSizeMode: 0,
    windowTitleFontSize: 10,
    windowTitleHideEmpty: false,
    windowTitleUndefined: "Desktop",
    windowTitleMarginsLeft: 6,
    windowTitleMarginsRight: 2
};
cfg(title, "General", titleCfg);
cfg(title, "Appearance", titleCfg);

top.addWidget("org.kde.plasma.appmenu");
top.addWidget("org.kde.plasma.panelspacer");

// Stats-style readouts (custom "Stats Dots" sensor face)
function monitor(name, sensors, labels, colours, rateMs) {
    var w = top.addWidget("org.kde.plasma.systemmonitor");
    cfg(w, "Appearance", { chartFace: "local.statsdots", title: name, updateRateLimit: rateMs });
    cfg(w, "Sensors", {
        highPrioritySensorIds: JSON.stringify(sensors),
        lowPrioritySensorIds: "[]",
        totalSensors: "[]"
    });
    cfg(w, "SensorLabels", labels);
    cfg(w, "SensorColors", colours);
}
var grey = "170,170,170";
monitor("CPU", ["cpu/all/usage"], { "cpu/all/usage": "CPU" }, { "cpu/all/usage": grey }, 3000);
monitor("RAM", ["memory/physical/usedPercent"], { "memory/physical/usedPercent": "RAM" },
        { "memory/physical/usedPercent": grey }, 5000);
monitor("SSD", ["disk/all/usedPercent"], { "disk/all/usedPercent": "SSD" },
        { "disk/all/usedPercent": grey }, 30000);
monitor("Network", ["network/all/upload", "network/all/download"],
        { "network/all/upload": " ", "network/all/download": " " },          // blank label = dot
        { "network/all/upload": "237,79,79", "network/all/download": "64,156,255" }, 2000);

var tray = top.addWidget("org.kde.plasma.systemtray");

// Clock sized to match the menu text. The clock widget renders roughly 2px per
// point and caps at the bar height, so this needs tuning per screen/scale.
var clock = top.addWidget("org.kde.plasma.digitalclock");
cfg(clock, "Appearance", {
    autoFontAndSize: false,
    fontFamily: "Inter Variable",
    fontSize: CLOCK_FONT_SIZE,
    fontWeight: 400,
    boldText: false,
    showDate: true,
    dateDisplayFormat: "BesideTime",
    dateFormat: "custom",
    customDateFormat: "ddd d MMM",
    showSeconds: 0
});

// ---------------------------------------------------------------- dock (right edge)
var dock = new Panel;
dock.location = "right";
dock.height = 50;
dock.floating = true;
dock.alignment = "center";
dock.lengthMode = "fit";
dock.hiding = "dodgewindows";
dock.opacity = "translucent";

// Layout, macOS-style: launchers | apps | Trash, with thin divider lines.
// local.dockdivider is a small custom widget in ~/.local/share/plasma/plasmoids.
dock.addWidget("org.kde.milou");                     // search
cfg(dock.addWidget("org.kde.plasma.kicker"), "General", { icon: "view-app-grid-symbolic" });  // application menu, same grid icon as the top bar
dock.addWidget("local.dockdivider");
cfg(dock.addWidget("org.kde.plasma.icontasks"), "General", {
    launchers: ["preferred://filemanager", "preferred://browser",
                "applications:net.thunderbird.Thunderbird.desktop",
                "applications:org.kde.konsole.desktop",
                "applications:org.kde.discover.desktop",
                "applications:systemsettings.desktop"],
    showOnlyCurrentDesktop: false,
    indicateAudioStreams: true,
    maxStripes: 1,
    iconSpacing: 2
});
dock.addWidget("local.dockdivider");
dock.addWidget("org.kde.plasma.trash");

print("TRAY_ID=" + tray.id + "\n");
