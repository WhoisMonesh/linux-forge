#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-fin.path
# Systemd unit: watch-fin.path (rh099)
[Unit]
Description=Watch fin
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
