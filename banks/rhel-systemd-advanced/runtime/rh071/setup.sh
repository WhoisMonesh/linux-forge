#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-bak.path
# Systemd unit: watch-bak.path (rh071)
[Unit]
Description=Watch bak
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
