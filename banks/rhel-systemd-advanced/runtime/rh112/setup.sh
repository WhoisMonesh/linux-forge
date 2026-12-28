#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-iam.path
# Systemd unit: watch-iam.path (rh112)
[Unit]
Description=Watch iam
[Path]
LEGACY_DRIFT_RH112
[Install]
WantedBy=multi-user.target
EOF
