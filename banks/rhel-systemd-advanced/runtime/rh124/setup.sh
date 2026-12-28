#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-meta.path
# Systemd unit: watch-meta.path (rh124)
[Unit]
Description=Watch meta
[Path]
LEGACY_DRIFT_RH124
[Install]
WantedBy=multi-user.target
EOF
