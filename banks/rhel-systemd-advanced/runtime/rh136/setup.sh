#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-blob.slice
# Systemd unit: app-blob.slice (rh136)
[Unit]
LEGACY_DRIFT_RH136
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
