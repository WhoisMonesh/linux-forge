#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-log.path
# Systemd unit: watch-log.path (rh120)
[Unit]
Description=Watch log
[Path]
LEGACY_DRIFT_RH120
[Install]
WantedBy=multi-user.target
EOF
