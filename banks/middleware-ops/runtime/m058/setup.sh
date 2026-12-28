#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/svc-geoip.service
# Systemd unit: svc-geoip.service (m058)
[Unit]
Description=svc-geoip service
[Service]
ExecStart=/usr/local/bin/svc-geoip
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable svc-geoip.service >/dev/null 2>&1 || true
systemctl stop svc-geoip.service >/dev/null 2>&1 || true
