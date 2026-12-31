#!/bin/sh

set -eu

ARCH=$(uname -m)

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --noconfirm \
	gettext \
	gtk3 \
	python \
	python-beautifulsoup4 \
	python-cairo \
	python-gobject \
	python-pillow \
	python-requests \
	python-setproctitle \
	python-tldextract \
	xapp

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano

# Comment this out if you need an AUR package
#make-aur-package PACKAGENAME

# If the application needs to be manually built that has to be done down here
make buildmo
cp -a usr/* /usr/
glib-compile-schemas /usr/share/glib-2.0/schemas/

if [ "${GITHUB_EVENT_NAME:-}" = "release" ]; then
	echo "${GITHUB_REF_NAME#v}" > ~/version
else
	head -n 1 debian/changelog | awk -F '[()]' '{print $2}' > ~/version
fi

# if you also have to make nightly releases check for DEVEL_RELEASE = 1
#
# if [ "${DEVEL_RELEASE-}" = 1 ]; then
# 	nightly build steps
# else
# 	regular build steps
# fi

# Note that when building manually, you want to output the version of the
# application to a ~/version file and remove VERSION from make-appimage.sh
