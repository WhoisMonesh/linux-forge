#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cache.path
# Systemd unit: watch-cache.path (rh077)
[Unit]
Description=Watch cache
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
