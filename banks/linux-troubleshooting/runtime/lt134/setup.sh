#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-batch.conf
# Data mount for batch
UUID=bad-batch /mnt/batch ext4 invalid_opt 0 0
EOF
