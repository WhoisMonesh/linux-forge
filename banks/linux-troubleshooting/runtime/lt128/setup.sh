#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-api.conf
# Data mount for api
UUID=bad-api /mnt/api ext4 invalid_opt 0 0
EOF
