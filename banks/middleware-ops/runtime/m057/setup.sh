#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/svc-fraud.service
# Systemd unit: svc-fraud.service (m057)
[Unit]
Description=svc-fraud service
[Service]
ExecStart=/usr/local/bin/svc-fraud
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable svc-fraud.service >/dev/null 2>&1 || true
systemctl stop svc-fraud.service >/dev/null 2>&1 || true
