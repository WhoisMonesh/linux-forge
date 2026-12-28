#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-cms.slice
# Systemd unit: app-cms.slice (rh147)
[Unit]
LEGACY_DRIFT_RH147
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
