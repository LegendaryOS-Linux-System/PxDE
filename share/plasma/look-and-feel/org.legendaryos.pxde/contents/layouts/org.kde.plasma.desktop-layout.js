var panel = new Panel;
panel.location = "bottom";
panel.height = 52;
panel.alignment = "center";
panel.lengthMode = "fit";
panel.floating = true;
panel.hiding = "none";

var kickoff = panel.addWidget("org.kde.plasma.kickoff");
kickoff.currentConfigGroup = ["General"];
kickoff.writeConfig("icon", "distributor-logo-legendaryos");

var tasks = panel.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("launchers", "applications:org.kde.dolphin.desktop,applications:org.kde.konsole.desktop,applications:firefox.desktop,applications:org.kde.systemsettings.desktop");
tasks.writeConfig("iconSpacing", "2");

panel.addWidget("org.kde.plasma.marginsseparator");
panel.addWidget("org.kde.plasma.systemtray");
var clock = panel.addWidget("org.kde.plasma.digitalclock");
clock.currentConfigGroup = ["Appearance"];
clock.writeConfig("showDate", "false");
clock.writeConfig("fontFamily", "Pixelify Sans");
clock.writeConfig("autoFontAndSize", "false");
clock.writeConfig("fontSize", "13");
panel.addWidget("org.kde.plasma.showdesktop");
