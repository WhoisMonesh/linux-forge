#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-calc.path
# Systemd unit: watch-calc.path (rh078)
[Unit]
Description=Watch calc
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
