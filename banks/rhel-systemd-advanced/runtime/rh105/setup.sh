#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-git.path
# Systemd unit: watch-git.path (rh105)
[Unit]
Description=Watch git
[Path]
LEGACY_DRIFT_RH105
[Install]
WantedBy=multi-user.target
EOF
