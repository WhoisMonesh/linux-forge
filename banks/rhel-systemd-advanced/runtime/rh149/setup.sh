#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-crm.slice
# Systemd unit: app-crm.slice (rh149)
[Unit]
LEGACY_DRIFT_RH149
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
