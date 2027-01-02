#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-bill.path
# Systemd unit: watch-bill.path (rh073)
[Unit]
Description=Watch bill
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
