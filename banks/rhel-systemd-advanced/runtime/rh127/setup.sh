#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-alert.slice
# Systemd unit: app-alert.slice (rh127)
[Unit]
LEGACY_DRIFT_RH127
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
