#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-arch.slice
# Systemd unit: app-arch.slice (rh130)
[Unit]
LEGACY_DRIFT_RH130
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
