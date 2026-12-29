#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-auth.path
# Systemd unit: watch-auth.path (rh069)
[Unit]
Description=Watch auth
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
