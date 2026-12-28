#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-acct.conf
# Data mount for acct
UUID=bad-acct /mnt/acct ext4 invalid_opt 0 0
EOF
