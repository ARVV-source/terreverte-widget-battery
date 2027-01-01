// SPDX-FileCopyrightText: 2026 ARVV-source
// SPDX-License-Identifier: GPL-3.0-or-later
// Battery. Almost everything comes from system signals; only the watts are polled, every 10 s.
import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.ksysguard.sensors as Sensors
import org.kde.plasma.components as PC
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.plasmoid
import org.kde.plasma.private.battery as Battery

PlasmoidItem {
    id: root

    readonly property string wattsSensor: "lmsensors/BAT0-acpi-0/power1"
    readonly property bool charging: battery.state === Battery.BatteryControlModel.Charging
    readonly property bool discharging: battery.state === Battery.BatteryControlModel.Discharging
    property int health: 0

    readonly property string status: {
        if (!battery.hasInternalBatteries) return i18n("No battery");
        if (charging) return timeLeft ? i18n("Charging, full in %1", timeLeft) : i18n("Charging");
        if (discharging) return timeLeft ? i18n("%1 left", timeLeft) : i18n("On battery");
        if (battery.state === Battery.BatteryControlModel.FullyCharged) return i18n("Full");
        return i18n("Plugged in, paused"); // reached the charge limit
    }
    readonly property string timeLeft: {
        const m = Math.round(battery.smoothedRemainingMsec / 60000);
        if (m <= 0) return "";
        return m < 60 ? i18n("%1 min", m) : i18n("%1 h %2 min", Math.floor(m / 60), m % 60);
    }

    Plasmoid.backgroundHints: PlasmaCore.Types.StandardBackground
    preferredRepresentation: fullRepresentation

    Battery.BatteryControlModel { id: battery }
    Instantiator { // health of the internal battery
        model: battery
        delegate: QtObject {
            required property var model
            readonly property int s: model.IsPowerSupply ? model.Capacity : 0
            onSChanged: if (s > 0) root.health = s
            Component.onCompleted: if (s > 0) root.health = s
        }
    }
    Sensors.Sensor { id: watts; sensorId: root.wattsSensor; updateRateLimit: 10000 }

    FontLoader { id: numbers; source: Qt.resolvedUrl("../fonts/Outfit-Medium.ttf") }

    fullRepresentation: Item {
        id: face
        Layout.minimumWidth: Kirigami.Units.gridUnit * 14
        Layout.minimumHeight: Kirigami.Units.gridUnit * 2.5
        Layout.preferredWidth: Kirigami.Units.gridUnit * 20
        Layout.preferredHeight: Kirigami.Units.gridUnit * 3

        HoverHandler { id: pointer }
        PC.ToolTip.visible: pointer.hovered && root.health > 0
        PC.ToolTip.text: i18n("Health %1%", root.health)
        PC.ToolTip.delay: Kirigami.Units.toolTipDelay

        RowLayout {
            anchors { left: parent.left; right: parent.right; verticalCenter: parent.verticalCenter }
            spacing: Kirigami.Units.gridUnit

            Row {
                visible: battery.hasInternalBatteries
                spacing: 2
                Accessible.role: Accessible.StaticText
                Accessible.name: battery.percent + "%"
                Text {
                    id: number
                    height: font.pixelSize
                    verticalAlignment: Text.AlignVCenter
                    text: battery.percent
                    font { family: numbers.name; pixelSize: Math.max(20, Math.min(46, Math.round(face.height))); letterSpacing: -0.5 }
                    color: Kirigami.Theme.textColor
                }
                PC.Label { anchors.baseline: number.baseline; text: "%"; font.pixelSize: Math.round(number.font.pixelSize * 0.4); opacity: 0.6 }
            }
            ColumnLayout {
                Layout.fillWidth: true
                spacing: Kirigami.Units.smallSpacing * 2
                RowLayout {
                    PC.Label {
                        Layout.fillWidth: true
                        text: root.status
                        font.weight: Font.DemiBold
                        elide: Text.ElideRight
                    }
                    PC.Label {
                        readonly property real w: Number(watts.value) || 0
                        visible: w >= 0.1
                        text: (root.charging ? "+" : "") + w.toFixed(1) + " W"
                        font { family: Kirigami.Theme.smallFont.family; pointSize: Kirigami.Theme.smallFont.pointSize; features: { "tnum": 1 } }
                        opacity: 0.7
                    }
                }
                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: 5
                    radius: 2.5
                    color: Qt.alpha(Kirigami.Theme.textColor, 0.14)
                    Rectangle {
                        height: parent.height
                        radius: parent.radius
                        width: parent.width * Math.max(0, Math.min(100, battery.percent)) / 100
                        color: root.discharging && battery.percent <= 10 ? Kirigami.Theme.negativeTextColor
                             : root.discharging && battery.percent <= 25 ? Kirigami.Theme.neutralTextColor : Kirigami.Theme.highlightColor
                    }
                }
            }
        }
    }
}
