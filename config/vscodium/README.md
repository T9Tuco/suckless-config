# VSCodium Void

The `void` theme from dwm and st for VSCodium: black background, white accents, mostly grayscale syntax with green strings.

![VSCodium with the Void theme](preview.png)

## Install

From the repository root:

```bash
python3 config/vscodium/build.py /tmp/void.vsix
codium --install-extension /tmp/void.vsix
```

Then pick **Void** with `Ctrl+K Ctrl+T`.

## Minimal layout (optional)

Add to your `settings.json`:

```json
"window.menuBarVisibility": "toggle",
"window.commandCenter": false,
"workbench.activityBar.location": "hidden",
"workbench.layoutControl.enabled": false,
"breadcrumbs.enabled": false,
"editor.minimap.enabled": false,
"editor.fontFamily": "'JetBrainsMono Nerd Font', monospace",
"editor.cursorStyle": "block",
"editor.cursorBlinking": "solid"
```

The transparency comes from picom, see `config/picom/picom.conf`.
