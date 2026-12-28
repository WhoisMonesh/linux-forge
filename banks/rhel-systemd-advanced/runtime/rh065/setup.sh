#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-alert.path
# Systemd unit: watch-alert.path (rh065)
[Unit]
Description=Watch alert
[Path]
LEGACY_DRIFT_RH065
[Install]
WantedBy=multi-user.target
EOF
