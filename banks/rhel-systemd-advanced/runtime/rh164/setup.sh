#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/app-form.slice
# Systemd unit: app-form.slice (rh164)
[Unit]
LEGACY_DRIFT_RH164
[Slice]
CPUQuota=50%
MemoryMax=1G
[Install]
WantedBy=multi-user.target
EOF
