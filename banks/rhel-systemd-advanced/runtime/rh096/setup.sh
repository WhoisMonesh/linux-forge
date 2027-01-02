#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-exp.path
# Systemd unit: watch-exp.path (rh096)
[Unit]
Description=Watch exp
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
