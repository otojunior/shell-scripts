#!/bin/sh
sudo apt update
sudo apt full-upgrade -y
sudo unattended-upgrade -v
sudo apt clean all
sudo apt autoclean -y
sudo apt autoremove --purge -y
flatpak upgrade -y
flatpak uninstall --unused -y
mise up
nix profile upgrade --all
sudo updatedb
