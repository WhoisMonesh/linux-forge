#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/svc-stream.service
# Systemd unit: svc-stream.service (m060)
[Unit]
Description=svc-stream service
[Service]
ExecStart=/usr/local/bin/svc-stream
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable svc-stream.service >/dev/null 2>&1 || true
systemctl stop svc-stream.service >/dev/null 2>&1 || true
