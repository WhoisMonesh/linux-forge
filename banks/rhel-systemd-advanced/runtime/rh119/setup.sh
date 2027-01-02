#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-kiosk.path
# Systemd unit: watch-kiosk.path (rh119)
[Unit]
Description=Watch kiosk
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
