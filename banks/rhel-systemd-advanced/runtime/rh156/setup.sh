#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-etl.slice
# Systemd unit: app-etl.slice (rh156)
[Unit]
restart_policy_never
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
