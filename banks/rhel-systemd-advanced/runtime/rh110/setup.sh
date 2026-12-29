#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-hook.path
# Systemd unit: watch-hook.path (rh110)
[Unit]
Description=Watch hook
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
