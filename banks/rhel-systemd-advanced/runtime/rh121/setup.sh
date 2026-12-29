#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-mail.path
# Systemd unit: watch-mail.path (rh121)
[Unit]
Description=Watch mail
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
