#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/agent-backup.service
# Systemd unit: agent-backup.service (m044)
[Unit]
Description=agent-backup service
[Service]
ExecStart=/usr/local/bin/agent-backup
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable agent-backup.service >/dev/null 2>&1 || true
systemctl stop agent-backup.service >/dev/null 2>&1 || true
