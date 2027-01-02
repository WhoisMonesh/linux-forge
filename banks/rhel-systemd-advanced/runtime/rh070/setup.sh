#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-auto.path
# Systemd unit: watch-auto.path (rh070)
[Unit]
Description=Watch auto
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
