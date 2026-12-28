#!/usr/bin/env bash
mkdir -p /etc/sysctl.d
cat <<'EOF' > /etc/sysctl.d/fix-kiosk.conf
# Kernel routing policy for kiosk
net.ipv4.tcp_syncookies=1
net.ipv4.ip_forward=0
vm.swappiness=10
EOF
