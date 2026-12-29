#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-idx.slice
# Systemd unit: app-idx.slice (rh175)
[Unit]
deprecated_unit_val
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
