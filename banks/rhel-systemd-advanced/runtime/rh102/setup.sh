#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-form.path
# Systemd unit: watch-form.path (rh102)
[Unit]
Description=Watch form
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
