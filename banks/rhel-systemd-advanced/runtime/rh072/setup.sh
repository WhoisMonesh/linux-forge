#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-batch.path
# Systemd unit: watch-batch.path (rh072)
[Unit]
Description=Watch batch
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
