#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cms.path
# Systemd unit: watch-cms.path (rh085)
[Unit]
Description=Watch cms
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
