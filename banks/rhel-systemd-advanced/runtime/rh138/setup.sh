#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-bus.slice
# Systemd unit: app-bus.slice (rh138)
[Unit]
LEGACY_DRIFT_RH138
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
