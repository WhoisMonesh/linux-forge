#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-geo.slice
# Systemd unit: app-geo.slice (rh166)
[Unit]
LEGACY_DRIFT_RH166
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
