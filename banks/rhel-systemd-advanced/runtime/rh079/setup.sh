#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cart.path
# Systemd unit: watch-cart.path (rh079)
[Unit]
Description=Watch cart
[Path]
deprecated_unit_val
[Install]
WantedBy=multi-user.target
EOF
