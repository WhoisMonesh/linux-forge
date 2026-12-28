#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-gw.path
# Systemd unit: watch-gw.path (rh108)
[Unit]
Description=Watch gw
[Path]
LEGACY_DRIFT_RH108
[Install]
WantedBy=multi-user.target
EOF
