#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-adm.slice
# Systemd unit: app-adm.slice (rh126)
[Unit]
LEGACY_DRIFT_RH126
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
