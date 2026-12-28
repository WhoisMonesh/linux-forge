#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-ing.slice
# Systemd unit: app-ing.slice (rh177)
[Unit]
LEGACY_DRIFT_RH177
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
