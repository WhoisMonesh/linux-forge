#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-docs.slice
# Systemd unit: app-docs.slice (rh154)
[Unit]
LEGACY_DRIFT_RH154
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
