#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-gql.conf
# Data mount for gql
UUID=bad-gql /mnt/gql ext4 invalid_opt 0 0
EOF
