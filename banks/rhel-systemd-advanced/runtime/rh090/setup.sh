#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-db.path
# Systemd unit: watch-db.path (rh090)
[Unit]
Description=Watch db
[Path]
LEGACY_DRIFT_RH090
[Install]
WantedBy=multi-user.target
EOF
