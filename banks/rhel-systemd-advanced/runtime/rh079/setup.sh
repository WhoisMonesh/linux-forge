#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cart.path
# Systemd unit: watch-cart.path (rh079)
[Unit]
Description=Watch cart
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
