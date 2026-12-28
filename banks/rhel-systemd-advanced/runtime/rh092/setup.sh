#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-docs.path
# Systemd unit: watch-docs.path (rh092)
[Unit]
Description=Watch docs
[Path]
LEGACY_DRIFT_RH092
[Install]
WantedBy=multi-user.target
EOF
