#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-etl.conf
# Data mount for etl
UUID=bad-etl /mnt/etl ext4 invalid_opt 0 0
EOF
