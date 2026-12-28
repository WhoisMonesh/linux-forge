#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-iam.conf
# Data mount for iam
UUID=bad-iam /mnt/iam ext4 invalid_opt 0 0
EOF
