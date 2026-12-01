#!/bin/sh
flatpak remote-ls --updates
flatpak update --user -y
flatpak update -y
flatpak uninstall --user --unused -y
flatpak uninstall --unused -y
