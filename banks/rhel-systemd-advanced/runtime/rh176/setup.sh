#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-img.slice
# Systemd unit: app-img.slice (rh176)
[Unit]
LEGACY_DRIFT_RH176
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
