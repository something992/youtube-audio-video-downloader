<# :
@echo off
chcp 65001 >nul
title YouTube Media Downloader v5.6
mode con: cols=76 lines=30
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ([System.IO.File]::ReadAllText('%~f0'))" || pause
exit /b
#>

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$Host.UI.RawUI.WindowTitle = "YouTube Media Downloader v5.6"

$esc      = [char]27
$pink     = "$esc[38;2;255;183;197m"
$deepPink = "$esc[38;2;255;110;155m"
$softPink = "$esc[38;2;255;215;225m"
$brown    = "$esc[38;2;165;110;85m"
$red      = "$esc[38;2;255;75;75m"
$white    = "$esc[38;2;255;245;248m"
$dim      = "$esc[38;2;180;130;145m"
$rst      = "$esc[0m"

$f1  = [char]0x273F
$f2  = [char]0x2740
$tl  = [char]0x256D
$tr  = [char]0x256E
$bl  = [char]0x2570
$br  = [char]0x256F
$hz  = [char]0x2500
$vt  = [char]0x2502
$arr = [char]0x25B8
$line68 = ([string]$hz) * 68
$line26 = ([string]$hz) * 26

# Auto-create a Desktop shortcut with a custom icon on first run
$batPath = (Get-Location).Path + "\Downloader.bat"
$lnkPath = [Environment]::GetFolderPath("Desktop") + "\YouTube Downloader.lnk"
if ((Test-Path $batPath) -and (-not (Test-Path $lnkPath))) {
    $ws = New-Object -ComObject WScript.Shell
    $sc = $ws.CreateShortcut($lnkPath)
    $sc.TargetPath = $batPath
    $sc.WorkingDirectory = (Get-Location).Path
    $sc.IconLocation = "imageres.dll,103"
    $sc.Save()
}

# One-time fast auto-install (yt-dlp package automatically includes FFmpeg & Deno)
if (-not (Get-Command yt-dlp -ErrorAction SilentlyContinue)) {
    Write-Host "`n  $pink$f1$white First-time setup: Installing yt-dlp & FFmpeg (only happens once)... $pink$f1$rst`n"
    winget install --id yt-dlp.yt-dlp -e --accept-package-agreements --accept-source-agreements
}

while ($true) {
    Clear-Host
    Write-Host ""
    Write-Host "                 $softPink.  *  $pink$f1  $deepPink$f2  $pink*  .   *  $deepPink$f1  $pink*  .             $softPink*  ."
    Write-Host "            $pink*  $deepPink$f1  $softPink.  *  $pink$f2  $deepPink$f1  $pink*  .  $deepPink$f2  $pink*  .  $deepPink$f1  $pink*  .         $pink."
    Write-Host "         $softPink.  *  $deepPink$f2  $pink*  $deepPink$f1  $softPink.  *  $pink$f1  $deepPink$f2  $pink*  $deepPink$f1  $softPink.  *  $deepPink$f2  $pink*  .     $softPink*  ."
    Write-Host "       $pink*  $deepPink$f1  $softPink.  *  $deepPink$f2  $pink*  $deepPink$f1  $softPink.  *  $deepPink$f1  $pink*  $deepPink$f2  $softPink.  *  $deepPink$f1  $pink*  $deepPink$f2  $softPink.     ."
    Write-Host "         $softPink.  *  $deepPink$f1  $pink*  .  $brown\   \  |  /   /  $pink.  *  $deepPink$f2  $pink*  .         $pink* ."
    Write-Host "            $pink*  .  $deepPink$f2  $pink*    $brown\  \ | /  /    $pink*  .  $deepPink$f1  $softPink.           ."
    Write-Host "                $softPink.        $brown\ \|/ /        $pink*        .  $deepPink$f1  $pink."
    Write-Host "           $pink.         .     $brown| | |     $softPink.          *     .   *"
    Write-Host "         $softPink*  .   $deepPink$f1  $pink.      $brown/ | | \      $pink.   *   .        $deepPink$f2  $pink.   *"
    Write-Host "       $pink.  *  .   $softPink.  *  $brown/  / | \  \  $pink.  *  .  $deepPink$f1  $softPink.  *  .  .  *  .  $pink* ."
    Write-Host "$red  $tl$line68$tr"
    Write-Host "$red  $vt          $pink$f1  $f2   $white YOUTUBE AUDIO & VIDEO DOWNLOADER   $f2  $f1          $red$vt"
    Write-Host "$red  $bl$line68$br`n"

    Write-Host -NoNewline "$red  $arr $white Paste YouTube Link & Press Enter: $softPink"
    $url = Read-Host
    if ([string]::IsNullOrWhiteSpace($url)) { continue }

    Write-Host "`n$red  $tl$line26 $white SELECT FORMAT $red$line26$tr"
    Write-Host "$red  $vt                                                                    $vt"
    Write-Host "$red  $vt   $pink[1]$white  Audio Only   $dim-$arr$pink  320 kbps MP3 (Single Track)               $red$vt"
    Write-Host "$red  $vt   $pink[2]$white  Video        $dim-$arr$pink  Best Quality MP4 (Single Video)           $red$vt"
    Write-Host "$red  $vt   $pink[3]$white  Playlist     $dim-$arr$pink  Full Playlist as 320 kbps MP3s            $red$vt"
    Write-Host "$red  $vt   $pink[4]$white  Exit App                                                 $red$vt"
    Write-Host "$red  $vt                                                                    $vt"
    Write-Host "$red  $bl$line68$br`n"

    Write-Host -NoNewline "$red  $arr $white Press $pink 1$white,$pink 2$white,$pink 3$white, or $pink 4${white}: "
    $key = [Console]::ReadKey($true)
    $choice = $key.KeyChar.ToString()
    Write-Host "$pink$choice$rst"

    if ($choice -eq "4") { break }

    Write-Host "`n   $pink$f1$white  Downloading... Please wait.  $pink$f1$red`n"

    if ($choice -eq "1") {
        & yt-dlp --no-playlist -x --audio-format mp3 --audio-quality 320K -o "%(title)s.%(ext)s" "$url"
    } elseif ($choice -eq "2") {
        & yt-dlp --no-playlist -f "bv*+ba/b" --merge-output-format mp4 -o "%(title)s.%(ext)s" "$url"
    } elseif ($choice -eq "3") {
        & yt-dlp --yes-playlist -x --audio-format mp3 --audio-quality 320K -o "%(playlist_title)s/%(playlist_index)s - %(title)s.%(ext)s" "$url"
    } else {
        Write-Host "  $red Invalid option. Returning to menu...$rst"
        Start-Sleep -Seconds 1
        continue
    }

    Write-Host "`n$red  $tl$line68$tr"
    Write-Host "$red  $vt        $pink$f1  $f2   $white DONE! File saved cleanly in your folder.   $f2  $f1        $red$vt"
    Write-Host "$red  $bl$line68$br$rst"
    Read-Host "  Press Enter to download another"
}
