#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-map.path
# Systemd unit: watch-map.path (rh122)
[Unit]
Description=Watch map
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
