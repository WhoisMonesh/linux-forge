#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-helix.conf
UUID=bad-helix /mnt/helix ext4 invalid_opt 0 0
EOF
