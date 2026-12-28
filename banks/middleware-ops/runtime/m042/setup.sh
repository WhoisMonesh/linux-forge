#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/agent-logs.service
# Systemd unit: agent-logs.service (m042)
[Unit]
Description=agent-logs service
[Service]
ExecStart=/usr/local/bin/agent-logs
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable agent-logs.service >/dev/null 2>&1 || true
systemctl stop agent-logs.service >/dev/null 2>&1 || true
