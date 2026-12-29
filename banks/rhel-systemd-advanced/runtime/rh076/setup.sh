#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-bus.path
# Systemd unit: watch-bus.path (rh076)
[Unit]
Description=Watch bus
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
