#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-cache.slice
# Systemd unit: app-cache.slice (rh139)
[Unit]
LEGACY_DRIFT_RH139
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
