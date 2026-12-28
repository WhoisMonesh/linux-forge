#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/svc-ledger.service
# Systemd unit: svc-ledger.service (m053)
[Unit]
Description=svc-ledger service
[Service]
ExecStart=/usr/local/bin/svc-ledger
Restart=no
[Install]
WantedBy=multi-user.target
# Systemd hardening baseline
EOF
systemctl disable svc-ledger.service >/dev/null 2>&1 || true
systemctl stop svc-ledger.service >/dev/null 2>&1 || true
