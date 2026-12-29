#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-key.path
# Systemd unit: watch-key.path (rh118)
[Unit]
Description=Watch key
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
