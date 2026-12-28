#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-auto.slice
# Systemd unit: app-auto.slice (rh132)
[Unit]
LEGACY_DRIFT_RH132
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
