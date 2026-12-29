#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-docs.path
# Systemd unit: watch-docs.path (rh092)
[Unit]
Description=Watch docs
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
