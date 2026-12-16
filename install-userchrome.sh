#!/bin/sh
# Install userChrome.css (square tabs) into the default Firefox profile.
# macOS and Linux. Quit Firefox first.
set -eu

case "$(uname)" in
  Darwin) base="$HOME/Library/Application Support/Firefox" ;;
  *)
    base="$HOME/.mozilla/firefox"
    [ "x$XDG_CONFIG_HOME" == "x" ] || base="$XDG_CONFIG_HOME/mozilla/firefox"
  ;;
esac
ini="$base/profiles.ini"
[ -f "$ini" ] || { echo "No profiles.ini in $base. Is Firefox installed?"; exit 1; }
if ! cat "$ini" >/dev/null 2>&1; then
  echo "Cannot read $ini."
  echo "macOS blocks this terminal from Firefox data. Do not use sudo: it does not help."
  echo "Fix: System Settings > Privacy & Security > Full Disk Access, turn on your terminal app, then run this script again."
  echo "Or install by hand: see README.md."
  exit 1
fi

# The [Install...] section holds the profile that Firefox opens by default.
rel=$(awk -F= '/^\[Install/{s=1;next} /^\[/{s=0} s&&$1=="Default"{print $2;exit}' "$ini")
[ -n "$rel" ] || rel=$(awk -F= '$1=="Path"{p=$2} $1=="Default"&&$2=="1"{print p;exit}' "$ini")
[ -n "$rel" ] || { echo "Cannot find the default profile in $ini."; exit 1; }
case "$rel" in /*) prof="$rel" ;; *) prof="$base/$rel" ;; esac
echo "Profile: $prof"

src="$(cd "$(dirname "$0")" && pwd)/userChrome/userChrome.css"
mkdir -p "$prof/chrome"
dst="$prof/chrome/userChrome.css"
if [ -f "$dst" ]; then cp "$dst" "$dst.bak.$(date +%Y%m%d%H%M%S)"; echo "Backup made of the old userChrome.css."; fi
cp "$src" "$dst"

pref='user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);'
grep -qF "$pref" "$prof/user.js" 2>/dev/null || echo "$pref" >> "$prof/user.js"

echo "Done. Start Firefox."
