#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-ha.path
# Systemd unit: watch-ha.path (rh109)
[Unit]
Description=Watch ha
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
