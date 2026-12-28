#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-ing.path
# Systemd unit: watch-ing.path (rh115)
[Unit]
Description=Watch ing
[Path]
LEGACY_DRIFT_RH115
[Install]
WantedBy=multi-user.target
EOF
