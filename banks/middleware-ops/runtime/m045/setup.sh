#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/agent-cert.service
# Systemd unit: agent-cert.service (m045)
[Unit]
Description=agent-cert service
[Service]
ExecStart=/usr/local/bin/agent-cert
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable agent-cert.service >/dev/null 2>&1 || true
systemctl stop agent-cert.service >/dev/null 2>&1 || true
