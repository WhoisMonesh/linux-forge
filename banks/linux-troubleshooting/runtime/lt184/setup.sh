#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-peak.conf
UUID=bad-peak /mnt/peak ext4 invalid_opt 0 0
EOF
