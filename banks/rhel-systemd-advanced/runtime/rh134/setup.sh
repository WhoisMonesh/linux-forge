#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-batch.slice
# Systemd unit: app-batch.slice (rh134)
[Unit]
LEGACY_DRIFT_RH134
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
