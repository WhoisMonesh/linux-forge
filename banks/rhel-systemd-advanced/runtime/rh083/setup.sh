#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-ci.path
# Systemd unit: watch-ci.path (rh083)
[Unit]
Description=Watch ci
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
