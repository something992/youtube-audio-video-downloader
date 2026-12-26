# 🌸 YouTube Audio & Video Downloader (Windows & Android)

A lightweight, double-click terminal app powered by `yt-dlp` and `ffmpeg` featuring a custom **sakura cherry-blossom ASCII tree**, single-key format & video resolution selection, automatic home-screen/desktop shortcuts, and one-time auto-setup.

---

## 💻 Which File Should I Use?

| Platform | File Name | How It Runs |
| :--- | :--- | :--- |
| **Windows 10 / 11 (PC & Laptop)** | **`windows-downloader.bat`** | Double-click to run + auto-creates a Desktop shortcut |
| **Android (Mobile Phone)** | **`android-setup.sh`** | One-line Termux setup + 1-tap Home Screen widget shortcut |

---

## 💻 For Windows (PC & Laptop)
1. Click **`windows-downloader.bat`** in the file list above, then click the **Download raw file** icon at the top right.
2. Double-click **`windows-downloader.bat`** *(if Windows SmartScreen appears, click **More info** > **Run anyway**)*.
3. On first launch, it automatically installs `yt-dlp` & `FFmpeg` via `winget` and creates a **`YouTube Downloader`** shortcut on your Desktop.
4. Paste any YouTube link and press **`1`** (320 kbps MP3), **`2`** (Best Quality MP4), or **`3`** (Full Playlist MP3).

---

## 📱 For Android (Mobile Phone)
*(Do **not** use the Play Store version of Termux—install both free apps from [F-Droid](https://f-droid.org "F-Droid official Android app store").)*

1. Install **[Termux](https://f-droid.org "Termux on F-Droid")** and **[Termux:Widget](https://f-droid.org "Termux Widget on F-Droid")** on your Android phone.
2. Open **Termux**, allow storage permission, and run this one-line installer:
   ```bash
   curl -sL https://githubusercontent.com | bash
   ```
3. Long-press your phone's Home Screen > **Widgets** > drag **Termux:Widget** onto your screen and select **`YouTube Downloader`**.
4. Tap the icon anytime to download **320 kbps MP3s**, **MP4 Videos (Best / 1080p / 720p / 480p)**, or **Full Playlists** straight into your phone's **`Downloads/YouTube`** folder.
