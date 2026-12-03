#!/bin/bash

# script to install applications and set configurations

echo "Turning off Bluetooth..."
if rfkill list bluetooth | grep -q "Soft blocked: no"; then
    rfkill block bluetooth
fi

echo "Cleaning up..."
sudo apt clean -y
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

echo "Installing applications"

echo " -------------------------- "
echo " Installing R..."
echo " -------------------------- "

#sudo add-apt-repository "deb https://cloud.r-project.org/bin/linux/ubuntu $(lsb_release -cs)-cran40/"
#sudo apt install --no-install-recommends r-base

sudo apt install -y r-base # install direct from ubuntu list of software

echo " -------------------------- "
echo " Installing Rstudio..."
echo " -------------------------- "

sudo apt install -y libcurl4-openssl-dev libssl-dev libxml2-dev libfontconfig1-dev libharfbuzz-dev libfribidi-dev libfreetype6-dev libpng-dev libtiff5-dev libjpeg-dev libpq-dev

sudo apt install -y rstudio # install direct from ubuntu list of software

#wget -P $HOME/Downloads https://download1.rstudio.org/electron/jammy/amd64/rstudio-2026.11.0-203-amd64.deb

#sudo apt install -y $HOME/Downloads/rstudio-*.deb

echo " -------------------------- "
echo " Installing Docker..."
echo " -------------------------- "

sudo apt install -y gnome-terminal

wget -P $HOME/Downloads https://desktop.docker.com/linux/main/amd64/docker-desktop-amd64.deb

sudo apt install -y $HOME/Downloads/docker-*.deb

echo " -------------------------- "
echo " Installing Spyder IDE..."
echo " -------------------------- "

sudo apt install -y python3 -m pip install pyenv
sudo apt install -y python3-venv pyqt5-dev-tools
sudo python3 -m pip install spyder

echo " -------------------------- "
echo " Installing vscode..."
echo " -------------------------- "

#sudo apt install -y python3 -m pip install pyenv
sudo snap install --classic code
code --install-extension ms-python.python
code --install-extension ms-python.vscode-pylance
code --install-extension ms-python.black-formatter
code --install-extension eamodio.gitlens
code --install-extension streetsidesoftware.code-spell-checker
code --install-extension ms-azuretools.vscode-docker

echo " -------------------------- "
echo " Create Python .venv and install packages..."
echo " -------------------------- "
echo "Location is $(pwd)"

sudo python3 -m venv .venv
source .venv/bin/activate

pip install datetime docx geopandas glob2 keras logging matplotlib numpy pandas pylatex pypdf pytest scipy selenium shapely scikit-learn statsmodels streamlit tensorflow --ignore-requires-python

deactivate

echo " -------------------------- "
echo " Install clamscan and clamd..."
echo " -------------------------- "

sudo apt install -y clamav clamav-daemon clamav-freshclam

# update database
sudo systemctl stop clamav-freshclam
sudo freshclam
sudo systemctl start clamav-freshclam

echo " -------------------------- "
echo " Installing misc..."
echo " -------------------------- "

# install simple-scan (for printer with scanner)
sudo apt update
sudo apt install simple-scan

# install Microsoft fonts
sudo apt install ttf-mscorefonts-installer

# or texlive for LaTeX
sudo apt-get install -y texlive-latex-extra

echo " -------------------------- "
echo " Installing WINE..."
echo " -------------------------- "

sudo dpkg --add-architecture i386
sudo apt install -y libvulkan1 libvulkan1:i386 mesa-vulkan-drivers mesa-vulkan-drivers:i386

sudo mkdir -pm755 /etc/apt/keyrings
sudo apt install -y winetricks
wget -O - https://dl.winehq.org/wine-builds/winehq.key | sudo gpg --dearmor -o /etc/apt/keyrings/winehq-archive.key -
sudo wget -NP /etc/apt/sources.list.d/ https://dl.winehq.org/wine-builds/ubuntu/dists/noble/winehq-noble.sources
sudo apt update
sudo apt install -y --install-recommends winehq-stable

echo " -------------------------- "
echo " Installing Libre writer and calc..."
echo " -------------------------- "

sudo apt install -y libreoffice-writer
sudo apt install -y libreoffice-calc

echo " -------------------------- "
echo " Installing Kolourpaint..."
echo " -------------------------- "
# sudo apt install -y pinta
sudo apt install -y kolourpaint

echo " -------------------------- "
echo " Installing Notepadqq..."
echo " -------------------------- "
sudo apt install -y notepadqq

echo " -------------------------- "
echo " Installing Trash CLI..."
echo " -------------------------- "

sudo apt install -y trash-cli

echo "Cleaning up..."
sudo apt clean -y
sudo apt autoclean -y
sudo apt autoremove -y


echo "Clearing RAM Cache (PageCache, dentries, and inodes)..."
echo 3 > /proc/sys/vm/drop_caches

sudo journalctl --vacuum-size=100M # restrict total log file size to 100MB
sudo journalctl --vacuum-time=7d # restrict logs to be no older than 7 days

rm -rf ~/.cache/* # remove user cache
rm -rf ~/.local/share/Trash/* # clean the trash
sudo trash-empty -y

echo "Finished"


