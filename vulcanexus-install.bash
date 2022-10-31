#!/bin/bash

###########################
# Vulcanexus Installation #
###########################
# Avoid prompt in apt
LANG=en_US.UTF-8

# Install external dependencies
sudo apt update
sudo apt install --yes --no-install-recommends software-properties-common curl gnupg lsb-release 
sudo add-apt-repository universe

# Add Vulcanexus repository
sudo curl -sSL https://raw.githubusercontent.com/eProsima/vulcanexus/master/vulcanexus.key -o /usr/share/keyrings/vulcanexus-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/vulcanexus-archive-keyring.gpg] http://repo.vulcanexus.org/debian $(source /etc/os-release
echo $UBUNTU_CODENAME) main" | sudo tee /etc/apt/sources.list.d/vulcanexus.list > /dev/null 

# Add Qt repository
sudo add-apt-repository --yes ppa:beineri/opt-qt-5.15.2-focal 

# Install Vulcanexus
sudo apt update
sudo apt install --yes --no-install-recommends vulcanexus-galactic-tools vulcanexus-galactic-simulation

###################################
# Webots dependency installations #
###################################

sudo apt install --yes libasound2 ros-galactic-teleop-twist-keyboard
