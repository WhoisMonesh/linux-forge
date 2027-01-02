#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-geo.path
# Systemd unit: watch-geo.path (rh104)
[Unit]
Description=Watch geo
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
