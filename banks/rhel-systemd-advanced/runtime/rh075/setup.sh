#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-boot.path
# Systemd unit: watch-boot.path (rh075)
[Unit]
Description=Watch boot
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
