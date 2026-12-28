#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-chat.path
# Systemd unit: watch-chat.path (rh082)
[Unit]
Description=Watch chat
[Path]
LEGACY_DRIFT_RH082
[Install]
WantedBy=multi-user.target
EOF
