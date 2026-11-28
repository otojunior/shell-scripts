#!/bin/sh
nix profile list --json |
  jq -r '.elements | keys[]' |
  while read -r package; do
    nix profile upgrade "$package"
  done
