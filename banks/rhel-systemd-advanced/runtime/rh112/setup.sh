#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-iam.path
# Systemd unit: watch-iam.path (rh112)
[Unit]
Description=Watch iam
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
