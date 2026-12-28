#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/svc-checkout.service
# Systemd unit: svc-checkout.service (m051)
[Unit]
Description=svc-checkout service
[Service]
ExecStart=/usr/local/bin/svc-checkout
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable svc-checkout.service >/dev/null 2>&1 || true
systemctl stop svc-checkout.service >/dev/null 2>&1 || true
