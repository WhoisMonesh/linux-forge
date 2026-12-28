#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/daemon-cache.service
# Systemd unit: daemon-cache.service (m046)
[Unit]
Description=daemon-cache service
[Service]
ExecStart=/usr/local/bin/daemon-cache
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable daemon-cache.service >/dev/null 2>&1 || true
systemctl stop daemon-cache.service >/dev/null 2>&1 || true
