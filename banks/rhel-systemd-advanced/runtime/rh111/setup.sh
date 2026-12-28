#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-hr.path
# Systemd unit: watch-hr.path (rh111)
[Unit]
Description=Watch hr
[Path]
LEGACY_DRIFT_RH111
[Install]
WantedBy=multi-user.target
EOF
