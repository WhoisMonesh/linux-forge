#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-iam.path
# Systemd unit: watch-iam.path (rh112)
[Unit]
Description=Watch iam
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
