#!/usr/bin/env bash
mkdir -p /etc/sysctl.d
cat <<'EOF' > /etc/sysctl.d/fix-beacon.conf
net.ipv4.ip_forward=0
EOF
