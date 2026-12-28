#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-bill.slice
# Systemd unit: app-bill.slice (rh135)
[Unit]
LEGACY_DRIFT_RH135
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
