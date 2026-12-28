#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/worker-cleanup.service
# Systemd unit: worker-cleanup.service (m040)
[Unit]
Description=worker-cleanup service
[Service]
ExecStart=/usr/local/bin/worker-cleanup
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable worker-cleanup.service >/dev/null 2>&1 || true
systemctl stop worker-cleanup.service >/dev/null 2>&1 || true
