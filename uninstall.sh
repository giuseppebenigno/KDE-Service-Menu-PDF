#!/bin/bash

# Determine if KDE is installed
if command -v kbuildsycoca6 >/dev/null 2>&1; then
    kde_version=6
elif command -v kbuildsycoca5 >/dev/null 2>&1; then
    kde_version=5
else
    echo "Plasma KDE 5 or Plasma KDE 6 environment required! Exit..."
    exit 1
fi

# Determine if running as root
if [[ $EUID -eq 0 ]]; then
    echo "Uninstalling system-wide KDE service menu..."

    bin_dir="/usr/local/bin"
    desktop_dir="/usr/share/kio/servicemenus/pdf"
    doc_dir="/usr/share/doc/kde-service-menu-pdf"
else
    echo "Uninstalling KDE service menu locally for user..."

    bin_dir="$HOME/.local/bin"
    desktop_dir="$HOME/.local/share/kio/servicemenus/pdf"
    doc_dir="$HOME/.local/share/doc/kde-service-menu-pdf"
fi

# Remove binaries
echo "Removing binaries..."
for f in bin/*kdialog; do
    [ -e "$f" ] || continue
    rm -vf "$bin_dir/$(basename "$f")"
done

# Remove service menus
echo "Removing service menus..."
for f in servicemenus/*; do
    [ -e "$f" ] || continue
    rm -vf "$desktop_dir/$(basename "$f")"
done

# Remove documentation
echo "Removing documentation..."
if [[ -d "$doc_dir" ]]; then
    rm -rvf "$doc_dir"
fi

# Remove the pdf service menu directory if it's empty
if [[ -d "$desktop_dir" ]] && [[ -z "$(ls -A "$desktop_dir")" ]]; then
    echo "Removing empty directory: $desktop_dir"
    rmdir -v "$desktop_dir"
fi

# Update KDE service cache
if [[ $kde_version -eq 6 ]]; then
    echo "Updating service cache (Plasma 6)"
    kbuildsycoca6 --noincremental >/dev/null 2>&1 || true
elif [[ $kde_version -eq 5 ]]; then
    echo "Updating service cache (Plasma 5)"
    kbuildsycoca5 --noincremental >/dev/null 2>&1 || true
fi

echo "Uninstallation completed!"
