#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-log.path
# Systemd unit: watch-log.path (rh120)
[Unit]
Description=Watch log
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
