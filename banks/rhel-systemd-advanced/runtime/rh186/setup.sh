#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-meta.slice
# Systemd unit: app-meta.slice (rh186)
[Unit]
LEGACY_DRIFT_RH186
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
