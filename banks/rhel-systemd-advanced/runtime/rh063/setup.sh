#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-acct.path
# Systemd unit: watch-acct.path (rh063)
[Unit]
Description=Watch acct
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
