#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-evt.path
# Systemd unit: watch-evt.path (rh095)
[Unit]
Description=Watch evt
[Path]
LEGACY_DRIFT_RH095
[Install]
WantedBy=multi-user.target
EOF
