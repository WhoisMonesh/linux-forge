#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-acct.path
# Systemd unit: watch-acct.path (rh063)
[Unit]
Description=Watch acct
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
