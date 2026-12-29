#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-meta.path
# Systemd unit: watch-meta.path (rh124)
[Unit]
Description=Watch meta
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
