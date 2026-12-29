#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cron.path
# Systemd unit: watch-cron.path (rh088)
[Unit]
Description=Watch cron
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
