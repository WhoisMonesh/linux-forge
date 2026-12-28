#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/daemon-search.service
# Systemd unit: daemon-search.service (m050)
[Unit]
Description=daemon-search service
[Service]
ExecStart=/usr/local/bin/daemon-search
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable daemon-search.service >/dev/null 2>&1 || true
systemctl stop daemon-search.service >/dev/null 2>&1 || true
