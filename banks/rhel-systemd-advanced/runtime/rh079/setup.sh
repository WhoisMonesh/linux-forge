#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cart.path
# Systemd unit: watch-cart.path (rh079)
[Unit]
Description=Watch cart
[Path]
LEGACY_DRIFT_RH079
[Install]
WantedBy=multi-user.target
EOF
