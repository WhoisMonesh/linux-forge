#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-fed.path
# Systemd unit: watch-fed.path (rh097)
[Unit]
Description=Watch fed
[Path]
LEGACY_DRIFT_RH097
[Install]
WantedBy=multi-user.target
EOF
