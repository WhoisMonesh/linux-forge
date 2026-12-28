#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-evt.slice
# Systemd unit: app-evt.slice (rh157)
[Unit]
LEGACY_DRIFT_RH157
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
