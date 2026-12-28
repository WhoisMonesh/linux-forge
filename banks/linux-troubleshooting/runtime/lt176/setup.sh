#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-nimbus.conf
UUID=bad-nimbus /mnt/nimbus ext4 invalid_opt 0 0
EOF
