#!/usr/bin/env bash
# Registers the linux-forge://update OS URL handler so one-click updates open your
# default Terminal and run `lf update` against this exact checkout.
set -euo pipefail

SCRIPT_DIR="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -P "$SCRIPT_DIR/.." && pwd)"
if [ -x "$REPO_ROOT/lf" ]; then
  LF_BIN="$REPO_ROOT/lf"
else
  LF_BIN="${LINUX_FORGE_BIN:-$HOME/.local/bin}/linux-forge"
fi

OS="$(uname -s)"
case "$OS" in
  Darwin)
    APP_DIR="$HOME/Applications/linux-forge Updater.app"
    mkdir -p "$HOME/Applications"
    rm -rf "$APP_DIR"
    TMP_SCPT="$(mktemp /tmp/lf-updater.XXXXXX.applescript)"
    trap 'rm -f "$TMP_SCPT"' EXIT
    cat >"$TMP_SCPT" <<EOF
on open location this_URL
  set cmd to "clear; cd '$REPO_ROOT' && '$LF_BIN' update; rc=\$?; echo ''; echo \"Update exit code: \$rc\"; read -r -p 'Press Enter to close...' _"
  tell application "Terminal"
    activate
    do script cmd
  end tell
end open location
on run
  set cmd to "clear; cd '$REPO_ROOT' && '$LF_BIN' update; rc=\$?; echo ''; echo \"Update exit code: \$rc\"; read -r -p 'Press Enter to close...' _"
  tell application "Terminal"
    activate
    do script cmd
  end tell
end run
EOF
    command -v osacompile >/dev/null 2>&1 || exit 0
    osacompile -o "$APP_DIR" "$TMP_SCPT"
    PLIST="$APP_DIR/Contents/Info.plist"
    /usr/libexec/PlistBuddy -c "Add :CFBundleIdentifier string dev.linuxforge.updater" "$PLIST" 2>/dev/null \
      || /usr/libexec/PlistBuddy -c "Set :CFBundleIdentifier dev.linuxforge.updater" "$PLIST"
    /usr/libexec/PlistBuddy -c "Delete :CFBundleURLTypes" "$PLIST" 2>/dev/null || true
    /usr/libexec/PlistBuddy -c "Add :CFBundleURLTypes array" "$PLIST"
    /usr/libexec/PlistBuddy -c "Add :CFBundleURLTypes:0 dict" "$PLIST"
    /usr/libexec/PlistBuddy -c "Add :CFBundleURLTypes:0:CFBundleURLName string linux-forge Updater" "$PLIST"
    /usr/libexec/PlistBuddy -c "Add :CFBundleURLTypes:0:CFBundleURLSchemes array" "$PLIST"
    /usr/libexec/PlistBuddy -c "Add :CFBundleURLTypes:0:CFBundleURLSchemes:0 string linux-forge" "$PLIST"
    LSREG="/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister"
    [ -x "$LSREG" ] && "$LSREG" -f "$APP_DIR" >/dev/null 2>&1 || true
    echo "  ✓ Registered linux-forge://update handler ($APP_DIR)"
    ;;
  Linux)
    APPS_DIR="$HOME/.local/share/applications"
    HELPER="$HOME/.local/share/linux-forge-open-updater.sh"
    mkdir -p "$APPS_DIR" "$(dirname "$HELPER")"
    cat >"$HELPER" <<EOF
#!/usr/bin/env bash
CMD="clear; cd '$REPO_ROOT' && '$LF_BIN' update; rc=\$?; echo ''; echo \"Update exit code: \$rc\"; read -r -p 'Press Enter to close...' _"
if command -v x-terminal-emulator >/dev/null 2>&1; then exec x-terminal-emulator -e bash -lc "\$CMD"
elif command -v gnome-terminal >/dev/null 2>&1; then exec gnome-terminal -- bash -lc "\$CMD"
elif command -v konsole >/dev/null 2>&1; then exec konsole -e bash -lc "\$CMD"
else exec bash -lc "\$CMD"; fi
EOF
    chmod +x "$HELPER"
    cat >"$APPS_DIR/linux-forge-updater.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=linux-forge Updater
Exec=$HELPER %u
Terminal=false
NoDisplay=true
MimeType=x-scheme-handler/linux-forge;
EOF
    command -v xdg-mime >/dev/null 2>&1 && xdg-mime default linux-forge-updater.desktop x-scheme-handler/linux-forge || true
    command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$APPS_DIR" >/dev/null 2>&1 || true
    echo "  ✓ Registered linux-forge://update handler ($APPS_DIR/linux-forge-updater.desktop)"
    ;;
esac
