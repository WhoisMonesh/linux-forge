#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/worker-export.service
# Systemd unit: worker-export.service (m037)
[Unit]
Description=worker-export service
[Service]
ExecStart=/usr/local/bin/worker-export
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable worker-export.service >/dev/null 2>&1 || true
systemctl stop worker-export.service >/dev/null 2>&1 || true
