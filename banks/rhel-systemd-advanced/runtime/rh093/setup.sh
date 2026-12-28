#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-edge.path
# Systemd unit: watch-edge.path (rh093)
[Unit]
Description=Watch edge
[Path]
LEGACY_DRIFT_RH093
[Install]
WantedBy=multi-user.target
EOF
