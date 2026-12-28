#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/worker-orders.service
# Systemd unit: worker-orders.service (m031)
[Unit]
Description=worker-orders service
[Service]
ExecStart=/usr/local/bin/worker-orders
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable worker-orders.service >/dev/null 2>&1 || true
systemctl stop worker-orders.service >/dev/null 2>&1 || true
