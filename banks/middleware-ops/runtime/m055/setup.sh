#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/svc-scheduler.service
# Systemd unit: svc-scheduler.service (m055)
[Unit]
Description=svc-scheduler service
[Service]
ExecStart=/usr/local/bin/svc-scheduler
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable svc-scheduler.service >/dev/null 2>&1 || true
systemctl stop svc-scheduler.service >/dev/null 2>&1 || true
