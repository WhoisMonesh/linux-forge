#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-hook.path
# Systemd unit: watch-hook.path (rh110)
[Unit]
Description=Watch hook
[Path]
LEGACY_DRIFT_RH110
[Install]
WantedBy=multi-user.target
EOF
