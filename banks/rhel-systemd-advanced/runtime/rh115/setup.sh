#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-ing.path
# Systemd unit: watch-ing.path (rh115)
[Unit]
Description=Watch ing
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
