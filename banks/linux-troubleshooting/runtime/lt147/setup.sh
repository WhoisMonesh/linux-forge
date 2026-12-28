#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-cms.conf
# Data mount for cms
UUID=bad-cms /mnt/cms ext4 invalid_opt 0 0
EOF
