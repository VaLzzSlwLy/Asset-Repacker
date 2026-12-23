# Asset Repacker

[English](README.md) | **Bahasa Indonesia**

Editor asset Unity berbasis Python (Tkinter + UnityPy). Lihat, edit, import, dan export isi file `.assets` / `.bundle` langsung dari satu aplikasi, lengkap dengan preview 3D.

## Fitur

**File**
- Buka banyak file sekaligus dalam bentuk tab, atau satu folder penuh
- Drag & drop
- Kelola dependency antar file dan buka dependency yang belum terbuka
- Backup `.bak` otomatis sebelum file asli ditimpa

**Asset**
- Daftar asset (Name, Type, Path ID, Size) dengan filter tipe dan pencarian di semua file terbuka
- Hierarki GameObject beserta komponennya
- Editor field: edit nilai, ikuti PPtr, tambah, duplikat, hapus, dan urutkan item array
- Kloning Material beserta texture-nya
- Hapus asset, dan cari pemakai sebuah mesh

**Import / Export**

| Tipe | Import | Export |
|---|---|---|
| Texture2D | png, jpg, jpeg, bmp, tga, tif, tiff, webp | Ya |
| Mesh | obj, dae (COLLADA) | obj |
| Raw (`.dat`) | Ya | Ya |

Import/export massal dari folder juga tersedia.

**Preview**
- Preview 3D dan texture
- Gizmo ala Blender: `W` geser, `E` putar, `R` skala, `Ctrl+Z` undo

## Bahasa

Tampilan aplikasi tersedia dalam bahasa Indonesia (bawaan) dan Inggris. Ganti lewat menu **Language / Bahasa**, lalu buka ulang aplikasinya.

## Instalasi

Butuh Python 3.

```bash
pip install UnityPy tkinterdnd2 numpy pillow moderngl
python all.py
```

`tkinterdnd2` (drag & drop) dan `moderngl` (renderer GPU) bersifat opsional.

## Build ke .exe (Windows)

Jalankan `build.bat`. Hasilnya ada di `dist\AssetRepacker.exe`.

## Shortcut

| Tombol | Fungsi |
|---|---|
| `Ctrl+O` | Buka file |
| `Ctrl+S` | Simpan |
| `Ctrl+W` | Tutup file |
| `Ctrl+F` | Cari di semua file terbuka |
| `Delete` | Hapus asset atau item terpilih |

## Plugin

Taruh file `.py` di folder `plugins/` di samping `all.py` (atau di samping `.exe`). Setiap file harus punya daftar `PLUGINS = [...]` berisi turunan class `Plugin`. Contoh lengkapnya ada di bagian atas `all.py`.

> Plugin adalah kode Python yang langsung dijalankan. Pakai hanya plugin dari sumber yang kamu percaya.

## Catatan

- Export ke `.dae` belum didukung.
- Simpan salinan file asli sebelum mengedit.
- Gunakan hanya pada asset yang memang boleh kamu modifikasi.
- Proyek ini tidak berafiliasi dengan Unity Technologies.

## Dibuat dengan bantuan AI

Jujur saja: proyek ini dikerjakan dengan banyak bantuan AI. Ide, kebutuhan fitur, dan arah pengembangan dari saya, sedangkan sebagian besar kode ditulis oleh AI. README, script build, dan ikon dibuat dengan Claude (Anthropic).

Kalau ketemu bug, silakan buka Issue.

## Kredit

Dibangun dengan [UnityPy](https://github.com/K0lb3/UnityPy).
