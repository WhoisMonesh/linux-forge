#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/worker-resize.service
# Systemd unit: worker-resize.service (m035)
[Unit]
Description=worker-resize service
[Service]
ExecStart=/usr/local/bin/worker-resize
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable worker-resize.service >/dev/null 2>&1 || true
systemctl stop worker-resize.service >/dev/null 2>&1 || true
