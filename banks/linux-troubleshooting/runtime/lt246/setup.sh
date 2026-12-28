#!/usr/bin/env bash
mkdir -p /etc/sysctl.d
cat <<'EOF' > /etc/sysctl.d/fix-map.conf
# Kernel routing policy for map
net.ipv4.tcp_syncookies=1
net.ipv4.ip_forward=0
vm.swappiness=10
EOF
