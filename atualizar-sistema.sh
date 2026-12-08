#!/bin/sh
sudo apt update
sudo apt upgrade -y
sudo apt full-upgrade -y
sudo apt clean all
sudo apt autoclean -y
sudo apt autoremove --purge -y
