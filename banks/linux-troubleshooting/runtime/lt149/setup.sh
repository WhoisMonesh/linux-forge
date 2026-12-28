#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-crm.conf
# Data mount for crm
UUID=bad-crm /mnt/crm ext4 invalid_opt 0 0
EOF
