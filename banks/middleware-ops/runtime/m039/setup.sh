#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/worker-notify.service
# Systemd unit: worker-notify.service (m039)
[Unit]
Description=worker-notify service
[Service]
ExecStart=/usr/local/bin/worker-notify
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable worker-notify.service >/dev/null 2>&1 || true
systemctl stop worker-notify.service >/dev/null 2>&1 || true
