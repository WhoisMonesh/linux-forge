#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/svc-invoice.service
# Systemd unit: svc-invoice.service (m052)
[Unit]
Description=svc-invoice service
[Service]
ExecStart=/usr/local/bin/svc-invoice
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable svc-invoice.service >/dev/null 2>&1 || true
systemctl stop svc-invoice.service >/dev/null 2>&1 || true
