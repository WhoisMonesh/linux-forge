#!/usr/bin/env bash
mkdir -p /etc/sysctl.d
cat <<'EOF' > /etc/sysctl.d/fix-meta.conf
# Kernel routing policy for meta
net.ipv4.tcp_syncookies=1
net.ipv4.ip_forward=0
vm.swappiness=10
EOF
