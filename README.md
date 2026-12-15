# Touchscreen Toggle

A button for the [Omarchy](https://omarchy.org) bar that turns the touchscreen on and off.

![The icon with the touchscreen on, and off](preview.png)

- Click to switch. The icon and tooltip show the current state.
- The choice survives a reload and a restart.
- The icon stays right when you switch from the Omarchy menu or a keybinding.
- Available in English and French, following Omarchy's language.

## Install

```bash
omarchy plugin add https://github.com/arthur-pbty/omarchy-touchscreen-toggle.git --enable
```

Move it along the bar with `omarchy bar put arthur-pbty.touchscreen-toggle --section left`.

## Good to know

With the touchscreen off, a finger can't press the button to turn it back on: use
the touchpad, a mouse, or a pen. From a keyboard, run `omarchy device touchscreen on`.

The plugin is only a button for Omarchy's own `omarchy-device-touchscreen` command,
so it needs a version of Omarchy that ships it.

## Remove

```bash
omarchy device touchscreen on
omarchy plugin remove arthur-pbty.touchscreen-toggle
```

## License

MIT
