#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-etl.path
# Systemd unit: watch-etl.path (rh094)
[Unit]
Description=Watch etl
[Path]
LEGACY_DRIFT_RH094
[Install]
WantedBy=multi-user.target
EOF
