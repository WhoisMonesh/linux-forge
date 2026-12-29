#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-grpc.path
# Systemd unit: watch-grpc.path (rh107)
[Unit]
Description=Watch grpc
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
