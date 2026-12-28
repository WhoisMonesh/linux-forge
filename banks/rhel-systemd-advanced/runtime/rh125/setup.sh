#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-acct.slice
# Systemd unit: app-acct.slice (rh125)
[Unit]
LEGACY_DRIFT_RH125
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
