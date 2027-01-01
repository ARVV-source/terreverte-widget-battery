<h1 align="center">Terreverte Battery</h1>

<p align="center">Charge, time left, watts and battery health for the KDE Plasma 6 desktop.</p>

<p align="center">
  <img alt="KDE Plasma 6" src="https://img.shields.io/badge/KDE_Plasma-6-8f9f5c?style=flat-square&logo=kde&logoColor=white">
  <a href="LICENSE"><img alt="License: GPL-3.0" src="https://img.shields.io/badge/license-GPL--3.0-8f9f5c?style=flat-square"></a>
</p>

<p align="center">
  <img src="screenshots/battery.png" width="424" alt="The widget at 86%, with the time left and the watts in use">
</p>

It uses the system colors.

Battery health shows when the pointer is over the widget.

The watts come from the `lmsensors/BAT0-acpi-0/power1` sensor. If your battery has another name, find it with `kstatsviewer --list` and change it in `package/contents/ui/main.qml`.

## Usage

    git clone https://github.com/ARVV-source/terreverte-widget-battery
    cd terreverte-widget-battery
    ./install.sh      # install, or update if you changed something
    ./uninstall.sh    # remove it

To move it or resize it: right-click the desktop → Enter Edit Mode.

The interface is in English, with a Spanish translation. To add a language, copy `po/es.po` to `po/<code>.po` and translate it.

The big numbers use [Outfit](https://github.com/Outfitio/Outfit-Fonts), by the Outfit Project Authors (SIL Open Font License 1.1): only its medium weight. The license is next to the font.

## More from Terreverte

Small pieces for a calm KDE desktop. Each one works on its own.

| | |
|---|---|
| [Style](https://github.com/ARVV-source/terreverte-style) | rounded corners and transparency |
| [Top Bar](https://github.com/ARVV-source/terreverte-top-bar) | active app, clock and system monitor |
| [Dock](https://github.com/ARVV-source/terreverte-dock) | a short dock with a wave |
| [Launcher](https://github.com/ARVV-source/terreverte-launcher) | full-screen app menu |
| [Clock](https://github.com/ARVV-source/terreverte-widget-clock) | big clock and date |
| [Music](https://github.com/ARVV-source/terreverte-widget-music) | what is playing |
| [Resources](https://github.com/ARVV-source/terreverte-widget-resources) | CPU, RAM, GPU and disk |
| [Notes](https://github.com/ARVV-source/terreverte-widget-notes) | quick notes |
| [Comics](https://github.com/ARVV-source/terreverte-widget-comics) | a random comic panel |
| [World Loading](https://github.com/ARVV-source/terreverte-world-splash) | login splash with chunks |

License: GPL-3.0-or-later
