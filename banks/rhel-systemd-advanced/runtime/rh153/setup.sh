#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-dns.slice
# Systemd unit: app-dns.slice (rh153)
[Unit]
LEGACY_DRIFT_RH153
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
