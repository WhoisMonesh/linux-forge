#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-key.path
# Systemd unit: watch-key.path (rh118)
[Unit]
Description=Watch key
[Path]
LEGACY_DRIFT_RH118
[Install]
WantedBy=multi-user.target
EOF
