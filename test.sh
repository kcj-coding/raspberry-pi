# chmod 777 /home/$USER/Desktop/test.sh
# sudo bash /home/$USER/Desktop/test.sh
# if in cd /home/$USER/Desktop then sudo bash ./test.sh

# find a file 
# find ~/-type f -name "file"

echo "Turning off Bluetooth..."
if rfkill list bluetooth | grep -q "Soft blocked: no"; then
    rfkill block bluetooth
fi

echo "Stopping all active web browsers..."
pkill -TERM -x firefox firefox-esr chrome google-chrome chromium chromium-browser brave opera vivaldi 2>/dev/null
sleep 2

echo "Beginning multi-browser web history and cookie purge..."

# ----------------------------------------------------
# 1. MOZILLA FIREFOX (Native, Snap, & Flatpak)
# ----------------------------------------------------
FIREFOX_PATHS=(
    "$HOME/.mozilla/firefox"
    "$HOME/snap/firefox/common/.mozilla/firefox"
    "$HOME/.var/app/org.mozilla.firefox/.mozilla/firefox")

for f_path in "${FIREFOX_PATHS[@]}"; do
    if [ -d "$f_path" ]; then
        echo " -> Cleaning Firefox data in: $f_path"
        find "$f_path" -type f -name "prefs.js" | while read -r prefs; do
            p_dir=$(dirname "$prefs")
            rm -f "$p_dir"/places.sqlite*     # History & Bookmarks
            rm -f "$p_dir"/cookies.sqlite*    # Cookies
            rm -f "$p_dir"/formhistory.sqlite* # Autofill
            rm -f "$p_dir"/sessionstore*.jsonlz4
            rm -rf "$p_dir"/cache2/*          # Local cache
        done
    fi
done
rm -rf "$HOME/.cache/mozilla/firefox/*"

# ----------------------------------------------------
# 2. CHROMIUM-BASED BROWSERS (Chrome, Chromium, Brave, Vivaldi, Opera)
# ----------------------------------------------------
# Map out standard config paths, sandboxed config paths, and cache directories
declare -A CHROMIUM_BROWSERS=(
    ["Google Chrome"]="$HOME/.config/google-chrome:$HOME/.cache/google-chrome"
    ["Chromium"]="$HOME/.config/chromium:$HOME/.cache/chromium"
    ["Chromium Snap"]="$HOME/snap/chromium/common/chromium:$HOME/snap/chromium/common/.cache/chromium"
    ["Chromium Flatpak"]="$HOME/.var/app/org.chromium.Chromium/config/chromium:$HOME/.var/app/org.chromium.Chromium/cache/chromium"
    ["Brave Browser"]="$HOME/.config/BraveSoftware/Brave-Browser:$HOME/.cache/BraveSoftware/Brave-Browser"
    ["Vivaldi"]="$HOME/.config/vivaldi:$HOME/.cache/vivaldi"
    ["Opera"]="$HOME/.config/opera:$HOME/.cache/opera"
)

for browser in "${!CHROMIUM_BROWSERS[@]}"; do
    # Split the config path and cache path
    IFS=":" read -r config_path cache_path <<< "${CHROMIUM_BROWSERS[$browser]}"
    
    if [ -d "$config_path" ]; then
        echo " -> Cleaning $browser history and cookies..."
        # Target Default and numbered profile folders (Profile 1, Profile 2, etc.)
        find "$config_path" -maxdepth 2 -type d \( -name "Default" -o -name "Profile *" \) | while read -r p_dir; do
            rm -f "$p_dir/History"*
            rm -f "$p_dir/Cookies"*
            rm -f "$p_dir/Web Data"*
            rm -f "$p_dir/Login Data"*
            if [ -d "$p_dir/Network" ]; then
                rm -f "$p_dir/Network/Cookies"*
            fi
        done
    fi
    
    if [ -d "$cache_path" ]; then
        rm -rf "$cache_path"/*
    fi
done

echo "Browser history deleted"

echo "Cleaning up..."
sudo apt autoclean -y
sudo apt autoremove -y

echo "Clearing RAM Cache (PageCache, dentries, and inodes)..."
echo 3 > /proc/sys/vm/drop_caches

sudo journalctl --vacuum-size=100M # restrict total log file size to 100MB
sudo journalctl --vacuum-time=7d # restrict logs to be no older than 7 days

rm -rf ~/.cache/* # remove user cache
rm -rf ~/.local/share/Trash/* # clean the trash

echo "Upgrading..."
sudo apt update
sudo apt upgrade -y

sudo systemctl stop clamav-freshclam
sudo freshclam
sudo systemctl start clamav-freshclam

# sudo clamdscan --fdpass --multiscan --recursive --infected /

# clear history of terminal
#set -o history
#history -c
#history -w
sudo rm -rf ~/.bash_history
sudo rm -rf $HOME/.bash_history
sudo rm -rf $HOME/.zsh_history
sudo rm -rf $HOME/.history

# Prompt the user for input
read -t 5 -p "Do you want to run a Clamdscan? (y/n): " choice

# Convert input to lowercase to handle 'Y' or 'y'
choice=$(echo "$choice" | tr '[:upper:]' '[:lower:]')

# Check if the user entered 'y'
if [ "$choice" = "y" ]; then
    echo "Starting Clamdscan..."
    # Runs a recursive scan on the home directory and only shows infected files
    #sudo clamscan -r --infected ~/
    sudo clamdscan --fdpass --multiscan --recursive --infected /
else
    echo "Scan cancelled."
fi
