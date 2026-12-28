#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/daemon-webhook.service
# Systemd unit: daemon-webhook.service (m048)
[Unit]
Description=daemon-webhook service
[Service]
ExecStart=/usr/local/bin/daemon-webhook
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable daemon-webhook.service >/dev/null 2>&1 || true
systemctl stop daemon-webhook.service >/dev/null 2>&1 || true
