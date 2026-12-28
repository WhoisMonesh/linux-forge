#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-file.slice
# Systemd unit: app-file.slice (rh160)
[Unit]
LEGACY_DRIFT_RH160
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
