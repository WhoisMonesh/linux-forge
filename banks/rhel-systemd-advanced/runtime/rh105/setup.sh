#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-git.path
# Systemd unit: watch-git.path (rh105)
[Unit]
Description=Watch git
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
