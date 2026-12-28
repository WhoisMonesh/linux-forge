#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-blob.path
# Systemd unit: watch-blob.path (rh074)
[Unit]
Description=Watch blob
[Path]
LEGACY_DRIFT_RH074
[Install]
WantedBy=multi-user.target
EOF
