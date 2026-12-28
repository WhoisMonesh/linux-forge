#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-flag.slice
# Systemd unit: app-flag.slice (rh162)
[Unit]
LEGACY_DRIFT_RH162
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
