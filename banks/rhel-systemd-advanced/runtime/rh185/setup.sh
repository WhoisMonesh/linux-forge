#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-mesh.slice
# Systemd unit: app-mesh.slice (rh185)
[Unit]
LEGACY_DRIFT_RH185
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
