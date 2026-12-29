#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-data.path
# Systemd unit: watch-data.path (rh089)
[Unit]
Description=Watch data
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
