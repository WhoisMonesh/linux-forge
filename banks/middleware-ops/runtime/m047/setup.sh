#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/daemon-queue.service
# Systemd unit: daemon-queue.service (m047)
[Unit]
Description=daemon-queue service
[Service]
ExecStart=/usr/local/bin/daemon-queue
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable daemon-queue.service >/dev/null 2>&1 || true
systemctl stop daemon-queue.service >/dev/null 2>&1 || true
