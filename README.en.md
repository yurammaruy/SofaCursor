<div align="center">

<img src="assets/banner.png" width="100%" alt="SofaCursor banner">

### Your gamepad is now a mouse. Stay on the couch.

[![Download](https://img.shields.io/badge/⬇_Download-latest_release-2A62B8?style=for-the-badge)](https://github.com/yurammaruy/SofaCursor/releases/latest)

[Português](README.md) · **English**

</div>

**SofaCursor** is a free, single-file gamepad-to-mouse tool for Windows 10 and 11. Great for a PC connected to the TV.

- Works with Xbox (XInput), PlayStation and generic controllers
- Move, click, right-click, drag and scroll pages (right stick: up, down, left, right); adjustable speed, dead zone and L2 / R2 triggers
- Turns itself off when it detects a game
- Toggle with `Ctrl + Alt + F9` or `START + SELECT`
- 9 languages, light, dark and high-contrast themes

## Quick start

1. Download **SofaCursor.cmd** from [Releases](https://github.com/yurammaruy/SofaCursor/releases/latest).
2. Connect your controller and double-click the file.
3. Pick your language under **Ajustes** (Settings), then press **Turn on**.

If no suitable Python is found, it downloads Python 3.13 from python.org, checks the digital signature and installs it for your user only. The installer console messages are in Portuguese.

## Verify your download

`certutil -hashfile SofaCursor.cmd SHA256` and compare with [SHA256SUMS.txt](SHA256SUMS.txt).

## License

Free to use and to share **unmodified**. See [LICENSE](LICENSE).
