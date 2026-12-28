#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-form.path
# Systemd unit: watch-form.path (rh102)
[Unit]
Description=Watch form
[Path]
LEGACY_DRIFT_RH102
[Install]
WantedBy=multi-user.target
EOF
