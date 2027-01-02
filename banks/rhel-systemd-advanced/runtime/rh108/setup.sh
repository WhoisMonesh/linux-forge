#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-gw.path
# Systemd unit: watch-gw.path (rh108)
[Unit]
Description=Watch gw
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
