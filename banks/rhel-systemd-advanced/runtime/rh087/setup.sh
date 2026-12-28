#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-crm.path
# Systemd unit: watch-crm.path (rh087)
[Unit]
Description=Watch crm
[Path]
LEGACY_DRIFT_RH087
[Install]
WantedBy=multi-user.target
EOF
