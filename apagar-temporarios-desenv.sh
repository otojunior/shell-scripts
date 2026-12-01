#!/bin/sh
find . -type d -name 'target' -prune -exec rm -rf {} +
find . -type d -name 'node_modules' -prune -exec rm -rf {} +
find . -type f -name '*.log' -delete
