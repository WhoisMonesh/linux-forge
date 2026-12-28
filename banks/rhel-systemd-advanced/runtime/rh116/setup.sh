#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-inv.path
# Systemd unit: watch-inv.path (rh116)
[Unit]
Description=Watch inv
[Path]
LEGACY_DRIFT_RH116
[Install]
WantedBy=multi-user.target
EOF
