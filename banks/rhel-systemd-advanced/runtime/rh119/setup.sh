#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-kiosk.path
# Systemd unit: watch-kiosk.path (rh119)
[Unit]
Description=Watch kiosk
[Path]
LEGACY_DRIFT_RH119
[Install]
WantedBy=multi-user.target
EOF
