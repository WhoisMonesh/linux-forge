#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/worker-mail.service
# Systemd unit: worker-mail.service (m032)
[Unit]
Description=worker-mail service
[Service]
ExecStart=/usr/local/bin/worker-mail
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable worker-mail.service >/dev/null 2>&1 || true
systemctl stop worker-mail.service >/dev/null 2>&1 || true
