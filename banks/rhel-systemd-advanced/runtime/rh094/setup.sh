#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-etl.path
# Systemd unit: watch-etl.path (rh094)
[Unit]
Description=Watch etl
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
