#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-geo.path
# Systemd unit: watch-geo.path (rh104)
[Unit]
Description=Watch geo
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
