#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/daemon-token.service
# Systemd unit: daemon-token.service (m049)
[Unit]
Description=daemon-token service
[Service]
ExecStart=/usr/local/bin/daemon-token
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable daemon-token.service >/dev/null 2>&1 || true
systemctl stop daemon-token.service >/dev/null 2>&1 || true
