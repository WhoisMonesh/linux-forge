#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cms.path
# Systemd unit: watch-cms.path (rh085)
[Unit]
Description=Watch cms
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
