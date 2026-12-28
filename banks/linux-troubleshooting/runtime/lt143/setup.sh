#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-cert.conf
# Data mount for cert
UUID=bad-cert /mnt/cert ext4 invalid_opt 0 0
EOF
