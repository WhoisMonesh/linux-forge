#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-adm.path
# Systemd unit: watch-adm.path (rh064)
[Unit]
Description=Watch adm
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
