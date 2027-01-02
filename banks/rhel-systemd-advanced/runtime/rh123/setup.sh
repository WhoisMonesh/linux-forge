#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-mesh.path
# Systemd unit: watch-mesh.path (rh123)
[Unit]
Description=Watch mesh
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
