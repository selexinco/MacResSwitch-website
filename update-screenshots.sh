#!/bin/bash
#
# Copies the App Store marketing images from the app project into this site,
# resized and compressed for the web (2000 px wide JPEGs, about 200 KB each).
#
# Usage: ./update-screenshots.sh [path to the app project]   (default: ../MacResSwitch)
#
# In the app project, rebuild the images first with: swift scripts/render-screenshots.swift
#

set -euo pipefail
cd "$(dirname "$0")"

APP_DIR="${1:-../MacResSwitch}"
SOURCE="${APP_DIR}/fastlane/screenshots/en-AU"

if [ ! -d "${SOURCE}" ]; then
    echo "Can't find ${SOURCE}. Pass the app project's folder as the first argument." >&2
    exit 1
fi

mkdir -p assets/screenshots
for image in "${SOURCE}"/*.png; do
    name="$(basename "${image}" .png)"
    sips -s format jpeg -s formatOptions 82 -Z 2000 "${image}" --out "assets/screenshots/${name}.jpg" >/dev/null
    echo "Updated assets/screenshots/${name}.jpg"
done
