#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/svc-audit.service
# Systemd unit: svc-audit.service (m056)
[Unit]
Description=svc-audit service
[Service]
ExecStart=/usr/local/bin/svc-audit
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable svc-audit.service >/dev/null 2>&1 || true
systemctl stop svc-audit.service >/dev/null 2>&1 || true
