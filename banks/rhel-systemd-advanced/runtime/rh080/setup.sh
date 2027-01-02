#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cdn.path
# Systemd unit: watch-cdn.path (rh080)
[Unit]
Description=Watch cdn
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
