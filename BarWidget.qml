import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Ui

// Omarchy does the work: omarchy-device-touchscreen switches the device off
// and remembers it across reloads and restarts. This is its button.
BarWidget {
  id: root
  moduleName: "arthur-pbty.touchscreen-toggle"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  property bool touchEnabled: true

  Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  // Omarchy keeps this file for as long as the touchscreen is off. Watching it
  // keeps the icon right when the menu or a keybinding does the switching.
  // Omarchy hardcodes ~/.local/state here, whatever XDG_STATE_HOME says.
  FileView {
    id: disabledFile
    path: Quickshell.env("HOME") + "/.local/state/omarchy/toggles/hypr/touchscreen-disabled-name"
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.touchEnabled = false
    onLoadFailed: root.touchEnabled = true
  }

  Process {
    id: toggle
    onExited: function(exitCode) {
      disabledFile.reload()
      if (exitCode !== 0)
        Quickshell.execDetached(["omarchy-notification-send", strings.t("title"), strings.t("failed")])
    }
  }

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    // nf-md-gesture_tap, nf-md-hand_back_right_off
    text: root.touchEnabled ? "\u{F0741}" : "\u{F1831}"
    dimmed: !root.touchEnabled
    tooltipText: root.touchEnabled ? strings.t("tooltip.on") : strings.t("tooltip.off")
    onPressed: {
      if (toggle.running) return
      toggle.command = ["omarchy-device-touchscreen", root.touchEnabled ? "off" : "on"]
      toggle.running = true
    }
  }
}
