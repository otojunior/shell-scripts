#!/bin/sh
nix profile list --json |
  jq -r '.elements | keys[]' |
  while read -r package; do
    echo "Updating $package..."
    nix profile upgrade "$package"
  done
