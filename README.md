# Carousel Studio Pro

A CEP panel for generating carousel animations in Adobe After Effects.

**Import media → select layers → choose a style → Generate Carousel.**

![Platform](https://img.shields.io/badge/platform-Windows-0078D4) ![After Effects](https://img.shields.io/badge/After%20Effects-2022%2B-9999FF) ![Version](https://img.shields.io/badge/version-1.0.0-19d3e6)

> **Project status:** The project author confirms that the extension has been tested inside Adobe After Effects and works as expected. The exact After Effects version used for that test has not been specified. The repository also includes offline Node.js tests for the panel/engine integration and mocked animation-engine behaviour.

## Features

- Seven carousel styles: 3D Coverflow, 3D Circular, Horizontal, Vertical, Infinite Loop, Perspective and Custom.
- Eleven built-in presets.
- Configurable animation timing, easing, spacing, depth, scale and effects.
- Generates a separate composition and keeps the original source layers untouched.
- Undo-friendly generation inside a single After Effects undo group.
- Remembers the panel's last-used settings.
- Works locally; no network connection or paid dependency is required by the extension.

## Compatibility

- Adobe After Effects 2022 (v22.0) and newer, as declared in the CEP manifest.
- Windows 10/11 installer scripts.
- CEP panel (HTML/CSS/JavaScript) with an ExtendScript animation engine. This is **not** a compiled native plug-in.

## Installation (Windows)

1. Download the repository (Code → Download ZIP) and extract it.
2. Close After Effects.
3. Run `install.bat`.
4. Restart After Effects.
5. Open **Window → Extensions → Carousel Studio Pro**.

The installer copies the extension to the current Windows user's Adobe CEP extensions folder and enables `PlayerDebugMode` for CSXS versions 9–12 under the current user's registry hive. This is required for unsigned CEP panels. It does not require administrator privileges.

**Security note:** Review `install.bat` before running it. It changes the current user's Adobe CEP registry settings and replaces the existing `CarouselStudioPro` extension folder if present. The uninstaller removes that extension folder and asks before removing the registry flag, because other unsigned CEP extensions may depend on it.

## Quick start

1. Add at least two image, video or pre-composition layers to an After Effects composition.
2. Select the layers you want to include.
3. Open **Carousel Studio Pro**.
4. Choose a style and optional preset.
5. Adjust settings if needed and click **GENERATE CAROUSEL**.

The extension creates a new carousel composition. The original footage and selected source layers are not modified. Use **Ctrl+Z** to undo the generated result.

## Project structure

```
install.bat
uninstall.bat
extension/
  CSXS/manifest.xml
  index.html
  css/style.css
  js/main.js
  jsx/engine.jsx
  icons/icon.svg
tests/
  ui-payloads.test.js
  mock-ae.test.js
```

## Run offline tests

Requires Node.js. From the repository root:

```bash
npm test
```

The tests exercise the real panel script with a stub DOM, feed its generated payloads into the engine test harness, and validate engine logic against a mocked After Effects scripting DOM. They are useful regression checks, but they are **not a substitute for testing in After Effects**.

## Troubleshooting

- **Panel menu is missing:** Restart After Effects and confirm the extension is installed under `%APPDATA%\Adobe\CEP\extensions\CarouselStudioPro`. Check that the required `PlayerDebugMode` registry value is enabled for the relevant CSXS version.
- **Panel is blank:** Use the panel's reload option. The included `.debug` file enables CEP remote debugging on port 8088.
- **Engine does not respond:** Confirm that `extension/jsx/engine.jsx` is present, then close and reopen the panel.
- **Managed computer:** Organization policies may prevent unsigned CEP extensions or registry changes.

## Uninstall

Run `uninstall.bat`. It removes only the Carousel Studio Pro extension folder for the current Windows user. It leaves generated compositions in After Effects projects. It asks before removing the shared CEP `PlayerDebugMode` registry flag.

## License

No open-source license has been selected yet. Unless a license is added, the source is publicly viewable but standard copyright restrictions still apply. Please contact the author before redistributing or modifying it.
