# Fliper

<p align="center">
  <img src="icon.ico" alt="Fliper Logo" width="128" height="128">
</p>

<p align="center">
  <strong>A lightweight Windows utility that fixes text typed in the wrong keyboard layout</strong>
</p>

<p align="center">
  Instantly convert selected text between English (QWERTY) and Russian (ЙЦУКЕН) keyboard layouts
</p>

---

## ✨ Features

- 🔄 **Auto-detection** — Automatically detects conversion direction based on text content
- ⌨️ **Customizable hotkey** — Default: `Ctrl+Home`, fully configurable
- 📋 **Clipboard preservation** — Your clipboard content remains intact after conversion
- 🚀 **Start with Windows** — Optional autorun at system startup
- ⚙️ **System tray integration** — Simple settings interface accessible from tray icon
- 🪶 **Lightweight** — Minimal resource usage, runs silently in the background

## 🎯 Use Case

Ever typed a whole sentence only to realize your keyboard was in the wrong layout?

```
Ghbdtn vbh!  →  Привет мир!
Руддщ цщкдв! →  Hello world!
```

Fliper fixes this instantly — just select the text and press the hotkey.

## 📦 Installation

### Option 1: Run the Script (requires AutoHotkey v2)

1. Install [AutoHotkey v2](https://www.autohotkey.com/)
2. Run `Fliper.ahk`

### Option 2: Use Pre-compiled Executable

1. Download `Fliper.exe` from [Releases](../../releases)
2. Run `Fliper.exe`

### Option 3: Compile from Source

```cmd
"C:\Program Files\AutoHotkey\v2\Compiler\Ahk2Exe.exe" /in Fliper.ahk /out Fliper.exe
```

## 🚀 Usage

1. **Select** the text typed in the wrong layout
2. **Press** the hotkey (default: `Ctrl+Home`)
3. **Done!** — Text is automatically converted and replaced

## ⚙️ Configuration

Access settings by:
- **Double-clicking** the tray icon, or
- **Right-clicking** the tray icon → "Settings"

### Available Settings

| Setting | Description |
|---------|-------------|
| **Hotkey** | Customize the keyboard shortcut for conversion |
| **Autorun** | Enable/disable automatic startup with Windows |

Settings are stored in `%AppData%\Fliper\settings.ini`

## 📁 Project Structure

```
Fliper/
├── Fliper.ahk       # Main script (AutoHotkey v2)
├── Fliper.exe       # Compiled executable
├── icon.ico         # Application icon
└── README.md        # Documentation
```

## 💻 System Requirements

- **OS:** Windows 10 / 11
- **Runtime:** [AutoHotkey v2](https://www.autohotkey.com/) (only required for running `.ahk` file)

## 🔧 How It Works

1. Captures selected text via clipboard
2. Analyzes character composition to detect current layout
3. Maps each character using QWERTY ↔ ЙЦУКЕН correspondence tables
4. Replaces the selection with converted text
5. Restores original clipboard content

## 📄 License

This project is licensed under the [MIT License](LICENSE).

---

<p align="center">
  Made with ❤️ for bilingual typists
</p>