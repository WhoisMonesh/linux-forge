#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-data.slice
# Systemd unit: app-data.slice (rh151)
[Unit]
LEGACY_DRIFT_RH151
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
