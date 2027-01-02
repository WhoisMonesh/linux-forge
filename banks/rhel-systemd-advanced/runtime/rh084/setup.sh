#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cli.path
# Systemd unit: watch-cli.path (rh084)
[Unit]
Description=Watch cli
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
