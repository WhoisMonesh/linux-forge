#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/worker-etl.service
# Systemd unit: worker-etl.service (m036)
[Unit]
Description=worker-etl service
[Service]
ExecStart=/usr/local/bin/worker-etl
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable worker-etl.service >/dev/null 2>&1 || true
systemctl stop worker-etl.service >/dev/null 2>&1 || true
