#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-db.conf
# Data mount for db
UUID=bad-db /mnt/db ext4 invalid_opt 0 0
EOF
