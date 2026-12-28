#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-cdn.slice
# Systemd unit: app-cdn.slice (rh142)
[Unit]
LEGACY_DRIFT_RH142
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
