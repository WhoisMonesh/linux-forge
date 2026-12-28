#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-ember.conf
UUID=bad-ember /mnt/ember ext4 invalid_opt 0 0
EOF
