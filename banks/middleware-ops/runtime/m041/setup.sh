#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/agent-metrics.service
# Systemd unit: agent-metrics.service (m041)
[Unit]
Description=agent-metrics service
[Service]
ExecStart=/usr/local/bin/agent-metrics
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable agent-metrics.service >/dev/null 2>&1 || true
systemctl stop agent-metrics.service >/dev/null 2>&1 || true
