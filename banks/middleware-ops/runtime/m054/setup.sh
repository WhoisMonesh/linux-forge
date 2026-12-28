#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/svc-gateway.service
# Systemd unit: svc-gateway.service (m054)
[Unit]
Description=svc-gateway service
[Service]
ExecStart=/usr/local/bin/svc-gateway
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable svc-gateway.service >/dev/null 2>&1 || true
systemctl stop svc-gateway.service >/dev/null 2>&1 || true
