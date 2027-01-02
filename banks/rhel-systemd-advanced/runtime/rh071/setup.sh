#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-bak.path
# Systemd unit: watch-bak.path (rh071)
[Unit]
Description=Watch bak
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
