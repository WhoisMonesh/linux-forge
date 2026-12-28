#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/worker-sync.service
# Systemd unit: worker-sync.service (m034)
[Unit]
Description=worker-sync service
[Service]
ExecStart=/usr/local/bin/worker-sync
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable worker-sync.service >/dev/null 2>&1 || true
systemctl stop worker-sync.service >/dev/null 2>&1 || true
