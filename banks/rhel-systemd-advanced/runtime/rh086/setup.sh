#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-core.path
# Systemd unit: watch-core.path (rh086)
[Unit]
Description=Watch core
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
