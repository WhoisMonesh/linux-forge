#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-idx.path
# Systemd unit: watch-idx.path (rh113)
[Unit]
Description=Watch idx
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
