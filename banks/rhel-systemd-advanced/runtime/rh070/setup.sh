#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-auto.path
# Systemd unit: watch-auto.path (rh070)
[Unit]
Description=Watch auto
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
