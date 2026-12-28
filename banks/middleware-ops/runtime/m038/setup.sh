#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/worker-index.service
# Systemd unit: worker-index.service (m038)
[Unit]
Description=worker-index service
[Service]
ExecStart=/usr/local/bin/worker-index
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable worker-index.service >/dev/null 2>&1 || true
systemctl stop worker-index.service >/dev/null 2>&1 || true
