#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cache.path
# Systemd unit: watch-cache.path (rh077)
[Unit]
Description=Watch cache
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
