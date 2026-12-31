#!/bin/sh

set -eu

ARCH=$(uname -m)
export ARCH
export OUTPATH=./dist
export ADD_HOOKS="self-updater.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export ICON=/usr/share/icons/hicolor/scalable/apps/webapp-manager.svg
export DESKTOP=/usr/share/applications/webapp-manager.desktop
export DEPLOY_PYTHON=1
export USE_HOST_DRIVERS=1

# Deploy dependencies
quick-sharun \
	/usr/bin/webapp-manager \
	/usr/lib/webapp-manager \
	/usr/share/webapp-manager \
	/usr/lib/libgtk-3.so* \
	/usr/lib/libxapp.so* \
	/usr/lib/libwebpdemux.so* \
	/usr/lib/libwebpmux.so*

# Additional changes can be done in between here

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Test the app for 12 seconds, if the test fails due to the app
# having issues running in the CI use --simple-test instead
quick-sharun --test ./dist/*.AppImage
