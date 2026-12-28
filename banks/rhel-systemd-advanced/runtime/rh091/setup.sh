#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-dns.path
# Systemd unit: watch-dns.path (rh091)
[Unit]
Description=Watch dns
[Path]
LEGACY_DRIFT_RH091
[Install]
WantedBy=multi-user.target
EOF
