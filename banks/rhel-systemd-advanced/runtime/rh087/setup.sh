#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-crm.path
# Systemd unit: watch-crm.path (rh087)
[Unit]
Description=Watch crm
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
