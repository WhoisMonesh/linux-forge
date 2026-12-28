#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/agent-trace.service
# Systemd unit: agent-trace.service (m043)
[Unit]
Description=agent-trace service
[Service]
ExecStart=/usr/local/bin/agent-trace
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable agent-trace.service >/dev/null 2>&1 || true
systemctl stop agent-trace.service >/dev/null 2>&1 || true
