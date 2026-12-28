#!/usr/bin/env bash
mkdir -p /etc/sysctl.d
cat <<'EOF' > /etc/sysctl.d/fix-nimbus.conf
net.ipv4.ip_forward=0
EOF
