#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-flow.path
# Systemd unit: watch-flow.path (rh101)
[Unit]
Description=Watch flow
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
