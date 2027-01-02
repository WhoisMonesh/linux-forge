#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-fed.path
# Systemd unit: watch-fed.path (rh097)
[Unit]
Description=Watch fed
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
