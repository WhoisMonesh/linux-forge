#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-file.path
# Systemd unit: watch-file.path (rh098)
[Unit]
Description=Watch file
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
