# Asset Repacker

**English** | [Bahasa Indonesia](README.id.md)

A Unity asset editor written in Python (Tkinter + UnityPy). View, edit, import and export the contents of `.assets` / `.bundle` files in one app, with a built-in 3D preview.

> The interface is available in Indonesian (default) and English. Switch it from the **Language / Bahasa** menu, then restart the app.

## Features

**Files**
- Open several files at once in tabs, or a whole folder
- Drag & drop
- Manage dependencies between files and open the missing ones
- Automatic `.bak` backup before the original file is overwritten

**Assets**
- Asset list (Name, Type, Path ID, Size) with type filter and search across all open files
- GameObject hierarchy with components
- Field editor: edit values, follow PPtr, add, duplicate, delete and reorder array items
- Clone a Material together with its textures
- Delete assets, and find which objects use a mesh

**Import / Export**

| Type | Import | Export |
|---|---|---|
| Texture2D | png, jpg, jpeg, bmp, tga, tif, tiff, webp | Yes |
| Mesh | obj, dae (COLLADA) | obj |
| Raw (`.dat`) | Yes | Yes |

Batch import/export from a folder is also available.

**Preview**
- 3D and texture preview
- Blender-style gizmo: `W` move, `E` rotate, `R` scale, `Ctrl+Z` undo

## Installation

Requires Python 3.

```bash
pip install UnityPy tkinterdnd2 numpy pillow moderngl
python all.py
```

`tkinterdnd2` (drag & drop) and `moderngl` (GPU renderer) are optional.

## Building an .exe (Windows)

Run `build.bat`. The result is in `dist\AssetRepacker.exe`.

## Shortcuts

| Key | Action |
|---|---|
| `Ctrl+O` | Open file |
| `Ctrl+S` | Save |
| `Ctrl+W` | Close file |
| `Ctrl+F` | Search all open files |
| `Delete` | Delete the selected asset or item |

## Plugins

Put `.py` files in a `plugins/` folder next to `all.py` (or next to the `.exe`). Each file needs a `PLUGINS = [...]` list of `Plugin` subclasses. There is a full example at the top of `all.py`.

> Plugins are Python code that runs directly. Only use plugins from sources you trust.

## Notes

- Export to `.dae` is not supported yet.
- Keep a copy of your original files before editing.
- Only use this on assets you are allowed to modify.
- This project is not affiliated with Unity Technologies.

## Made with AI assistance

To be honest: this project was built with a lot of help from AI. The idea, feature requirements and direction are mine, while most of the code was written by AI. The README, build script and icon were made with Claude (Anthropic).

If you find a bug, please open an Issue.

## Credits

Built with [UnityPy](https://github.com/K0lb3/UnityPy).
