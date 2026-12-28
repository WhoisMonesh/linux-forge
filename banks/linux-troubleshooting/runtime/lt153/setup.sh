#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-dns.conf
# Data mount for dns
UUID=bad-dns /mnt/dns ext4 invalid_opt 0 0
EOF
