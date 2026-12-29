#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-api.path
# Systemd unit: watch-api.path (rh066)
[Unit]
Description=Watch api
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
