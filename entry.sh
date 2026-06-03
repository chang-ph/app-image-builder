#!/bin/bash

recipe_file=${1:-recipe.yml}
/app/squashfs-root/AppRun --skip-appimage --recipe "$recipe_file"

export ARCH="$(uname -m)"
export APPIMAGE_EXTRACT_AND_RUN=1
export URUNTIME_PRELOAD=0

echo "Generating AppImage..."
appimagetool --no-appstream AppDir out.AppImage
