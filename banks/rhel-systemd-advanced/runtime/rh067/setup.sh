#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-app.path
# Systemd unit: watch-app.path (rh067)
[Unit]
Description=Watch app
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
