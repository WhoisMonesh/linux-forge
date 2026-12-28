#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/worker-pdf.service
# Systemd unit: worker-pdf.service (m033)
[Unit]
Description=worker-pdf service
[Service]
ExecStart=/usr/local/bin/worker-pdf
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable worker-pdf.service >/dev/null 2>&1 || true
systemctl stop worker-pdf.service >/dev/null 2>&1 || true
