#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-form.conf
# Data mount for form
UUID=bad-form /mnt/form ext4 invalid_opt 0 0
EOF
