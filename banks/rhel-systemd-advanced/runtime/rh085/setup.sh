#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cms.path
# Systemd unit: watch-cms.path (rh085)
[Unit]
Description=Watch cms
[Path]
LEGACY_DRIFT_RH085
[Install]
WantedBy=multi-user.target
EOF
