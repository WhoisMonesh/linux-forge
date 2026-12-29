#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-arch.path
# Systemd unit: watch-arch.path (rh068)
[Unit]
Description=Watch arch
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
