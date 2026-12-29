#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cdn.path
# Systemd unit: watch-cdn.path (rh080)
[Unit]
Description=Watch cdn
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
