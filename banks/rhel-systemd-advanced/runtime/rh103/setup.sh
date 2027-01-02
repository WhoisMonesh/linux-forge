#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-fw.path
# Systemd unit: watch-fw.path (rh103)
[Unit]
Description=Watch fw
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
