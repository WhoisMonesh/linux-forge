#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-inv.path
# Systemd unit: watch-inv.path (rh116)
[Unit]
Description=Watch inv
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
