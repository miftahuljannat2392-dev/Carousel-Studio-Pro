# Carousel Studio Pro v1.0.0

A CEP extension for generating carousel animations in Adobe After Effects.

**Import media → select layers → choose a style → Generate Carousel.**

![Platform](https://img.shields.io/badge/platform-Windows-0078D4) ![After Effects](https://img.shields.io/badge/After%20Effects-2022%2B-9999FF) ![Version](https://img.shields.io/badge/version-1.0.0-19d3e6)

> **Testing:** The project owner confirms that the extension has been tested inside Adobe After Effects and that everything works as expected. The exact After Effects version used for that test was not specified. Offline Node.js regression tests were also run during release preparation and passed.

## Features

- Seven carousel styles: 3D Coverflow, 3D Circular, Horizontal, Vertical, Infinite Loop, Perspective and Custom.
- Eleven built-in presets.
- Configurable animation timing, easing, spacing, depth, scale and effects.
- Creates a separate composition and keeps the original source layers untouched.
- Undo-friendly generation inside a single After Effects undo group.
- Remembers the panel's last-used settings.
- Works locally; the extension does not require an internet connection or paid dependency.

## Compatibility

- Adobe After Effects 2022 (v22.0) and newer, as declared in the CEP manifest.
- Windows 10/11 installer scripts.
- CEP panel (HTML/CSS/JavaScript) with an ExtendScript animation engine. This is **not** a compiled native plug-in.

## Installation (Windows)

1. Download the repository (**Code → Download ZIP**) and extract it.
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
cd tests
node ui-payloads.test.js
node mock-ae.test.js
```

The UI test runs the panel script with a stub DOM and generates the payloads consumed by the mock-engine test. The mock test exercises the engine against a mocked After Effects scripting DOM. Both tests passed during release preparation. These automated checks are useful regression tests, but they are **not a substitute for testing in After Effects**.

## Troubleshooting

- **Panel menu is missing:** Restart After Effects and confirm the extension is installed under `%APPDATA%\Adobe\CEP\extensions\CarouselStudioPro`. Check that the required `PlayerDebugMode` registry value is enabled for the relevant CSXS version.
- **Panel is blank:** Right-click the panel and choose reload, then restart After Effects. If it persists, reinstall and confirm the extension files were copied completely.
- **Engine does not respond:** Confirm that `extension/jsx/engine.jsx` is present, then close and reopen the panel.
- **Managed computer:** Organization policies may prevent unsigned CEP extensions or registry changes.

## Uninstall

Run `uninstall.bat`. It removes only the Carousel Studio Pro extension folder for the current Windows user. It leaves generated compositions in After Effects projects. It asks before removing the shared CEP `PlayerDebugMode` registry flag.

## License

No open-source license has been selected yet. Unless a license is added, the source is publicly viewable but standard copyright restrictions still apply. Please contact the author before redistributing or modifying it.
