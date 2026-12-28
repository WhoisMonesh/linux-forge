#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-drift.conf
UUID=bad-drift /mnt/drift ext4 invalid_opt 0 0
EOF
