#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-db.path
# Systemd unit: watch-db.path (rh090)
[Unit]
Description=Watch db
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
