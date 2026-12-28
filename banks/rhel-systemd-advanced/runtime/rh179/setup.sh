#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-job.slice
# Systemd unit: app-job.slice (rh179)
[Unit]
LEGACY_DRIFT_RH179
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
