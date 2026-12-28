#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-edge.slice
# Systemd unit: app-edge.slice (rh155)
[Unit]
LEGACY_DRIFT_RH155
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
