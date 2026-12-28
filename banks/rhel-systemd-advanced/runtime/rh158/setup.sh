#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-exp.slice
# Systemd unit: app-exp.slice (rh158)
[Unit]
LEGACY_DRIFT_RH158
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
