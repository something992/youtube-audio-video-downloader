#!/data/data/com.termux/files/usr/bin/bash

PINK='\033[38;2;255;183;197m'
DEEP_PINK='\033[38;2;255;110;155m'
SOFT_PINK='\033[38;2;255;215;225m'
RED='\033[38;2;255;75;75m'
WHITE='\033[38;2;255;245;248m'
RST='\033[0m'

clear
echo -e "${PINK}✿${WHITE} Setting up Sakura YouTube Downloader for Android... ${PINK}✿${RST}\n"

# 1. Request storage access so files save to phone's Download folder
termux-setup-storage
sleep 2

# 2. Update & install Python + FFmpeg + yt-dlp
pkg update -y && pkg upgrade -y
pkg install -y python ffmpeg
pip install -U yt-dlp

# 3. Create Termux:Widget shortcut folder and the Sakura Downloader script
mkdir -p ~/.shortcuts
cat << 'EOF' > ~/.shortcuts/"YouTube Downloader"
#!/data/data/com.termux/files/usr/bin/bash

PINK='\033[38;2;255;183;197m'
DEEP_PINK='\033[38;2;255;110;155m'
SOFT_PINK='\033[38;2;255;215;225m'
BROWN='\033[38;2;165;110;85m'
RED='\033[38;2;255;75;75m'
WHITE='\033[38;2;255;245;248m'
DIM='\033[38;2;180;130;145m'
RST='\033[0m'

OUT_DIR="/sdcard/Download/YouTube"
mkdir -p "$OUT_DIR"

while true; do
    clear
    echo ""
    echo -e "          ${SOFT_PINK}. * ${PINK}✿ ${DEEP_PINK}❀ ${PINK}* . * ${DEEP_PINK}✿ ${PINK}* .      ${SOFT_PINK}* ."
    echo -e "       ${PINK}* ${DEEP_PINK}✿ ${SOFT_PINK}. * ${PINK}❀ ${DEEP_PINK}✿ ${PINK}* . ${DEEP_PINK}❀ ${PINK}* . ${DEEP_PINK}✿ ${PINK}* .   ${PINK}."
    echo -e "     ${SOFT_PINK}. * ${DEEP_PINK}❀ ${PINK}* ${DEEP_PINK}✿ ${SOFT_PINK}. * ${PINK}✿ ${DEEP_PINK}❀ ${PINK}* ${DEEP_PINK}✿ ${SOFT_PINK}. * ${DEEP_PINK}❀ ${PINK}* . ${SOFT_PINK}* ."
    echo -e "       ${SOFT_PINK}. * ${DEEP_PINK}✿ ${PINK}* . ${BROWN}\\  \\ | /  / ${PINK}. * ${DEEP_PINK}❀ ${PINK}* .   ${PINK}* ."
    echo -e "          ${PINK}* . ${DEEP_PINK}❀ ${PINK}*  ${BROWN}\\ \\|/ /  ${PINK}* . ${DEEP_PINK}✿ ${SOFT_PINK}.     ."
    echo -e "        ${PINK}.       .   ${BROWN}| | |   ${SOFT_PINK}.       *  ."
    echo -e "      ${SOFT_PINK}* .  ${DEEP_PINK}✿ ${PINK}.    ${BROWN}/ | | \\    ${PINK}.  *  .  ${DEEP_PINK}❀ ${PINK}."
    echo -e "    ${PINK}. * .  ${SOFT_PINK}. *  ${BROWN}/ / | \\ \\  ${PINK}. * . ${DEEP_PINK}✿ ${SOFT_PINK}. * . ${PINK}*"
    echo -e "${RED}╭──────────────────────────────────────────────╮"
    echo -e "${RED}│    ${PINK}✿ ❀  ${WHITE}YOUTUBE AUDIO & VIDEO DOWNLOADER  ${PINK}❀ ✿ ${RED}│"
    echo -e "${RED}╰──────────────────────────────────────────────╯${RST}\n"

    echo -ne "${RED}▸ ${WHITE}Paste YouTube Link: ${SOFT_PINK}"
    read -r url
    [ -z "$url" ] && continue

    echo -e "\n${RED}╭─────────────── ${WHITE}SELECT FORMAT ${RED}────────────────╮"
    echo -e "${RED}│ ${PINK}[1]${WHITE} Audio Only  ${DIM}-▸${PINK} 320 kbps MP3              ${RED}│"
    echo -e "${RED}│ ${PINK}[2]${WHITE} Video MP4   ${DIM}-▸${PINK} Choose Video Quality      ${RED}│"
    echo -e "${RED}│ ${PINK}[3]${WHITE} Playlist    ${DIM}-▸${PINK} Full Playlist (320k MP3)  ${RED}│"
    echo -e "${RED}│ ${PINK}[4]${WHITE} Exit App                                 ${RED}│"
    echo -e "${RED}╰──────────────────────────────────────────────╯${RST}\n"

    echo -ne "${RED}▸ ${WHITE}Tap ${PINK}1${WHITE}, ${PINK}2${WHITE}, ${PINK}3${WHITE}, or ${PINK}4${WHITE}: "
    read -n 1 -r choice
    echo -e "${PINK}${choice}${RST}\n"

    [ "$choice" = "4" ] && exit 0

    if [ "$choice" = "1" ]; then
        echo -e "  ${PINK}✿${WHITE} Downloading 320 kbps MP3... ${PINK}✿${RST}\n"
        yt-dlp --no-playlist -x --audio-format mp3 --audio-quality 320K -o "$OUT_DIR/%(title)s.%(ext)s" "$url"
    elif [ "$choice" = "2" ]; then
        echo -e "${RED}╭────────────── ${WHITE}VIDEO QUALITY ${RED}────────────────╮"
        echo -e "${RED}│ ${PINK}[1]${WHITE} Best Quality ${DIM}-▸${PINK} Max Available (4K/1080p) ${RED}│"
        echo -e "${RED}│ ${PINK}[2]${WHITE} 1080p HD     ${DIM}-▸${PINK} Full HD MP4              ${RED}│"
        echo -e "${RED}│ ${PINK}[3]${WHITE} 720p HD      ${DIM}-▸${PINK} Standard HD MP4          ${RED}│"
        echo -e "${RED}│ ${PINK}[4]${WHITE} 480p SD      ${DIM}-▸${PINK} Data Saver MP4           ${RED}│"
        echo -e "${RED}╰─────────────────────────────────────────────╯${RST}\n"

        echo -ne "${RED}▸ ${WHITE}Select Quality (${PINK}1${WHITE}-${PINK}4${WHITE}): "
        read -n 1 -r q
        echo -e "${PINK}${q}${RST}\n"

        case "$q" in
            1) FMT="bv*+ba/b" ;;
            2) FMT="bv*[height<=1080]+ba/b[height<=1080]" ;;
            3) FMT="bv*[height<=720]+ba/b[height<=720]" ;;
            4) FMT="bv*[height<=480]+ba/b[height<=480]" ;;
            *) echo -e "${RED}Invalid quality option.${RST}"; sleep 1; continue ;;
        esac

        echo -e "  ${PINK}✿${WHITE} Downloading Video MP4... ${PINK}✿${RST}\n"
        yt-dlp --no-playlist -f "$FMT" --merge-output-format mp4 -o "$OUT_DIR/%(title)s.%(ext)s" "$url"
    elif [ "$choice" = "3" ]; then
        echo -e "  ${PINK}✿${WHITE} Downloading Playlist MP3s... ${PINK}✿${RST}\n"
        yt-dlp --yes-playlist -x --audio-format mp3 --audio-quality 320K -o "$OUT_DIR/%(playlist_title)s/%(playlist_index)s - %(title)s.%(ext)s" "$url"
    else
        echo -e "${RED}Invalid option.${RST}"
        sleep 1
        continue
    fi

    echo -e "\n${RED}╭──────────────────────────────────────────────╮"
    echo -e "${RED}│   ${PINK}✿ ❀  ${WHITE}DONE! Saved in Download/YouTube   ${PINK}❀ ✿  ${RED}│"
    echo -e "${RED}╰──────────────────────────────────────────────╯${RST}"
    read -p "Press Enter to download another..."
done
EOF

chmod +x ~/.shortcuts/"YouTube Downloader"
echo -e "\n${PINK}✿${WHITE} Setup Complete! Add the 'Termux:Widget' shortcut to your Home Screen. ${PINK}✿${RST}"
