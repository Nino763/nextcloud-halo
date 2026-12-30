#!/bin/sh
# Downloads Halo from GitHub and installs it in Nextcloud's Custom CSS app.
# Usage: OCC="docker exec -u www-data nextcloud php occ" sh update-halo.sh
set -eu

# occ command, depends on the installation
OCC=${OCC:-"sudo -u www-data php /var/www/nextcloud/occ"}
SOURCE=${SOURCE:-"https://raw.githubusercontent.com/Nino763/nextcloud-halo/main"}
# Remove halo-launchpad.css if LaunchPad is not used
FILES=${FILES:-"halo-nextcloud.css halo-launchpad.css"}

css=""
for file in $FILES; do
    part=$(curl -fsSL --max-time 30 "$SOURCE/$file")
    # Refuses an error page or a truncated file
    case "$part" in
        "/* ==="*"HALO"*"}") ;;
        *) echo "Halo: $file is invalid, nothing was changed." >&2; exit 1 ;;
    esac
    css="$css$part
"
done

current=$($OCC config:app:get theming_customcss customcss 2>/dev/null || true)
if [ "$current" = "$(printf '%s' "$css")" ]; then
    echo "Halo is already up to date."
    exit 0
fi

$OCC config:app:set theming_customcss customcss --value="$css" >/dev/null
# Changes the CSS address, so browsers load the new version
$OCC config:app:set theming_customcss cachebuster --value="$(date +%s)" >/dev/null
echo "Halo has been updated."
