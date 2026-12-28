#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/svc-mailer.service
# Systemd unit: svc-mailer.service (m059)
[Unit]
Description=svc-mailer service
[Service]
ExecStart=/usr/local/bin/svc-mailer
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable svc-mailer.service >/dev/null 2>&1 || true
systemctl stop svc-mailer.service >/dev/null 2>&1 || true
