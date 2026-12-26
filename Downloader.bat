@echo off
cd /d "%~dp0"

:: Automatically install yt-dlp and ffmpeg if missing on the user's PC
where yt-dlp >nul 2>nul || winget install --id yt-dlp.yt-dlp -e --silent --accept-package-agreements --accept-source-agreements
where ffmpeg >nul 2>nul || winget install --id Gyan.FFmpeg.Essentials -e --silent --accept-package-agreements --accept-source-agreements

:start
cls
set /p "url=Paste YouTube link here and press Enter: "
echo.
echo Choose what you want to download:
echo   [1] Audio only (320 kbps MP3)
echo   [2] Video (Best Quality MP4)
echo.
set /p "choice=Type 1 or 2 and press Enter: "

if "%choice%"=="1" (
    yt-dlp --no-playlist -x --audio-format mp3 --audio-quality 320K "%url%"
) else (
    yt-dlp --no-playlist -f "bv*+ba/b" --merge-output-format mp4 "%url%"
)

echo.
echo Done! File saved in your folder.
pause
goto start
