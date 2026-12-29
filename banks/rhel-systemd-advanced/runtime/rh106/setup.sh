#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-gql.path
# Systemd unit: watch-gql.path (rh106)
[Unit]
Description=Watch gql
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
