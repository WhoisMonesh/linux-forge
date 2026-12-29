#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-edge.path
# Systemd unit: watch-edge.path (rh093)
[Unit]
Description=Watch edge
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
